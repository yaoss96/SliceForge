"""Record the incumbent/bound trajectory of one SliceForge ILP solve.

    python -m flow.anytime <W> <mode> <time_limit> <out.json> [device]

Builds the same model as sliceforge.run.synthesize and logs every new
incumbent (time, objective, bound) through a Gurobi callback.
"""

import json
import sys
import time

import gurobipy as gp
from gurobipy import GRB

from sliceforge import ilp as ilpmod


def main():
    W = int(sys.argv[1])
    mode = sys.argv[2]
    tl = float(sys.argv[3])
    out = sys.argv[4]
    device = sys.argv[5] if len(sys.argv) > 5 else '7series'
    trace = []
    t0 = [None]

    orig_optimize = gp.Model.optimize

    def cb(model, where):
        if where == GRB.Callback.MIPSOL:
            trace.append({'t': model.cbGet(GRB.Callback.RUNTIME),
                          'obj': model.cbGet(GRB.Callback.MIPSOL_OBJ),
                          'bound': model.cbGet(GRB.Callback.MIPSOL_OBJBND)})

    def optimize(self, callback=None):
        t0[0] = time.time()
        return orig_optimize(self, cb)

    gp.Model.optimize = optimize
    mdl = ilpmod.SliceForgeModel(W, W, S=3, chain_mode=mode, device=device)
    sol = mdl.solve(time_limit=tl, verbose=False, threads=8)
    rec = {'W': W, 'mode': mode, 'device': device, 'time_limit': tl,
           'final_slices': sol['slices'], 'mipgap': sol['mipgap'],
           'runtime_s': sol['runtime_s'], 'trace': trace}
    with open(out, 'w') as fh:
        json.dump(rec, fh, indent=1)
    print(json.dumps({k: rec[k] for k in rec if k != 'trace'}))
    for t in trace:
        print('%8.1f s  obj %.4f  bound %.4f' % (t['t'], t['obj'], t['bound']))


if __name__ == '__main__':
    main()

"""Report ILP model sizes without solving (for the complexity paragraph)."""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from sliceforge.ilp import SliceForgeModel                      # noqa: E402

SF = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def size(W, S=3, mode='dense'):
    mdl = SliceForgeModel(W, W, S=S, chain_mode=mode)
    import gurobipy as gp
    real = gp.Model.optimize

    def stop(self, *a, **k):
        self.update()
        stop.stats = dict(vars=self.NumVars, bins=self.NumBinVars,
                          ints=self.NumIntVars, cons=self.NumConstrs,
                          nz=self.NumNZs)
        raise KeyboardInterrupt

    gp.Model.optimize = stop
    try:
        mdl.solve(time_limit=1, verbose=False)
    except KeyboardInterrupt:
        pass
    finally:
        gp.Model.optimize = real
    return stop.stats


if __name__ == '__main__':
    out = {}
    for W in (4, 8, 12, 16):
        out[W] = size(W)
        print(W, out[W], flush=True)
    with open(os.path.join(SF, 'results', 'model_size.json'), 'w') as fh:
        json.dump(out, fh, indent=2)

"""Experiment matrix for the camera-ready cross-device study.

    python flow/cr_devices.py <out.json> <part> [<part> ...]

7-series parts reuse the Virtex-7 SliceForge netlists (same slice); for
UltraScale+ parts the SliceForge netlists come from the P=8 model
(rtl/sfdu, rtl/sffu, CARRY8 macros).  Baselines are the same sources on
every device; their CARRY4 cells are retargeted by Vivado on UltraScale+.
"""

import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SF = os.path.dirname(HERE)
RTL = os.path.join(SF, 'rtl')

ILP_LAT_S = {8: 3, 12: 4, 16: 4}         # smallest feasible depth of [1]


def is_usplus(part):
    return part.startswith(('xczu', 'xcku', 'xcvu', 'xcau', 'xcvc'))


def points(part):
    us = is_usplus(part)
    out = []
    for W in (4, 8, 12, 16):
        for method in ('vivado_area', 'vivado_speed', 'ilp'):
            out.append({'method': method, 'W': W})
        if W in ILP_LAT_S:
            S = ILP_LAT_S[W]
            out.append({'method': 'ilplat', 'W': W, 'tag': '_S%d' % S,
                        'module': 'ilp_mult_%db' % W,
                        'ports': ['a', 'b', 'r'],
                        'srcs': [os.path.join(RTL, 'ilp_lat',
                                              'ilp_mult_%db_S%d.v' % (W, S))]})
        if W != 12:
            out += [{'method': 'bw', 'W': W}, {'method': 'sm', 'W': W}]
        for mode in ('sfd', 'sff'):
            src = mode + ('u' if us else '')
            mod = '%s_mult_%dx%d' % (src, W, W)
            out.append({'method': mode, 'W': W, 'module': mod,
                        'ports': ['a', 'b', 'r'],
                        'srcs': [os.path.join(RTL, src, mod + '.v')]})
    for pt in out:
        pt['part'] = part
        pt['tag'] = pt.get('tag', '') + '_' + part.split('-')[0]
    return out


def main():
    outpath = sys.argv[1]
    matrix = []
    for part in sys.argv[2:]:
        matrix += points(part)
    for pt in matrix:
        for s in pt.get('srcs', []):
            assert os.path.exists(s), s
    with open(outpath, 'w') as fh:
        json.dump(matrix, fh, indent=1)
    print(len(matrix), 'points')


if __name__ == '__main__':
    main()

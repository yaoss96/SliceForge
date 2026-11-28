"""Per-width UltraScale+ results: SliceForge model vs. measured slices, and
every method's slices/CPD per device (prints a plain-text report)."""

import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))
WS = os.path.dirname(HERE)


def main():
    rows = [r for r in json.load(open(os.path.join(WS, 'results',
                                                   'cr_devus.json')))
            if 'error' not in r]
    d = {(r['part'], r['method'], r['W']): r for r in rows}
    parts = sorted({r['part'] for r in rows})
    meths = ['vivado_area', 'vivado_speed', 'ilp', 'ilplat', 'bw', 'sm',
             'sff', 'sfd']
    for part in parts:
        print('==', part)
        for W in (4, 8, 12, 16):
            print('  W=%d' % W)
            for m in meths:
                r = d.get((part, m, W))
                if not r:
                    continue
                extra = ''
                if m in ('sfd', 'sff'):
                    src = m + 'u'
                    js = os.path.join(WS, 'rtl', src,
                                      '%s_mult_%dx%d.json' % (src, W, W))
                    model = json.load(open(js))['slices']
                    extra = '  model %d' % model
                print('    %-13s lut %4d carry %3d slices %4d (tight %4s) '
                      'cpd %.2f%s'
                      % (m, r['lut'], r['carry4'], r['slice_logic'],
                         r.get('slice_logic_tight'), 1000.0 / r['fmax_mhz'],
                         extra))


if __name__ == '__main__':
    main()

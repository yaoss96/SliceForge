"""Camera-ready numbers: latency-oriented ILP-LUT rows and the cross-device
study.  Writes paper/results_cr.tex and paper/tab_devices.tex.

    python flow/mk_cr.py <paper_dir> <main_results_dir>

<main_results_dir> holds the published Table III records (vivado_ip.json,
final.json, ...); this workspace's results/ holds the camera-ready runs.
"""

import json
import math
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
WS = os.path.dirname(HERE)
RES = os.path.join(WS, 'results')
SUM_W = (8, 12, 16)


def load(path):
    if not os.path.exists(path):
        return []
    with open(path) as fh:
        return [r for r in json.load(fh) if 'error' not in r]


def cpd(r):
    return 1000.0 / r['fmax_mhz']


def pct(a, b):
    return 100.0 * (a - b) / b


def avg(v):
    return sum(v) / float(len(v)) if v else float('nan')


def fmt(v):
    return '%.0f\\%%' % abs(v)


def short(part):
    return part.split('-')[0]


def main():
    paper = sys.argv[1]
    mac = []

    def m(name, val):
        mac.append('\\newcommand{\\%s}{%s}' % (name, val))

    # ---------------- latency-oriented ILP-LUT on the Virtex-7 device ----
    v7 = 'xc7vx330tffg1157-3'
    cal = {(r['method'], r['W']): r for r in load(os.path.join(RES, 'cr_calib.json'))}
    pub = {}
    # same files, same precedence as mktables.main()
    for name in ('vivado_ip.json', 'single.json', 'single2.json', 'sm16.json',
                 'ablation.json', 'final.json', 'final2.json'):
        for r in load(os.path.join(sys.argv[2], name)):
            pub[(r['method'], r['W'])] = r
    lat = [cal[('ilplat', W)] for W in SUM_W]
    dflt = [cal[('ilp', W)] if ('ilp', W) in cal else pub[('ilp', W)]
            for W in SUM_W]
    dc = [-pct(cpd(a), cpd(b)) for a, b in zip(lat, dflt)]
    dl = [pct(a['lut'], b['lut']) for a, b in zip(lat, dflt)]
    m('ilplatcpdlo', fmt(min(dc)))
    m('ilplatcpdhi', fmt(max(dc)))
    m('ilplatlutlo', fmt(min(dl)))
    m('ilplatluthi', fmt(max(dl)))
    sff = [pub[('sff', W)] for W in SUM_W]
    m('flatslicegain', fmt(avg([pct(a['slice_logic'], b['slice_logic'])
                               for a, b in zip(sff, lat)])))
    m('flatcpdgain', fmt(avg([pct(cpd(a), cpd(b)) for a, b in zip(sff, lat)])))

    # ---------------- cross-device study -----------------------------------
    rows = load(os.path.join(RES, 'cr_dev7.json')) + \
        load(os.path.join(RES, 'cr_devus.json'))
    # the Virtex-7 row comes from the published Table III records plus the
    # S_min runs, so it matches the main table exactly
    v7rows = []
    for (meth, W), r in sorted(pub.items()):
        if meth in ('vivado_area', 'vivado_speed', 'ilp', 'bw', 'sm',
                    'sfd', 'sff') and W in (4, 8, 12, 16):
            v7rows.append(dict(r, part=v7))
    for (meth, W), r in sorted(cal.items()):
        if meth == 'ilplat':
            v7rows.append(dict(r, part=v7))
    rows = v7rows + rows
    dev = {}
    for r in rows:
        dev[(r['part'], r['method'], r['W'])] = r
    parts = []
    for r in rows:
        if r['part'] not in parts:
            parts.append(r['part'])
    summary = {}
    for part in parts:
        def g(meth, W):
            return dev.get((part, meth, W))
        out = {}
        for arm in ('sfd', 'sff'):
            for base in ('vivado_area', 'vivado_speed', 'ilp', 'ilplat'):
                ds, dd = [], []
                for W in SUM_W:
                    a, b = g(arm, W), g(base, W)
                    if a and b:
                        ds.append(pct(a['slice_logic'], b['slice_logic']))
                        dd.append(pct(cpd(a), cpd(b)))
                out[(arm, base)] = (avg(ds), avg(dd), len(ds))
            # against the smallest LUT-based generator at each width
            best = []
            for W in SUM_W:
                a = g(arm, W)
                cands = [g(x, W) for x in ('ilp', 'ilplat', 'bw', 'sm')
                         if g(x, W)]
                if a and cands:
                    b = min(cands, key=lambda r: r['slice_logic'])
                    best.append(pct(a['slice_logic'], b['slice_logic']))
            out[(arm, 'best')] = (avg(best), None, len(best))
        summary[part] = out
    with open(os.path.join(RES, 'cr_devices_summary.json'), 'w') as fh:
        json.dump({p: {'%s|%s' % k: v for k, v in s.items()}
                   for p, s in summary.items()}, fh, indent=1)
    for part in parts:
        s = summary[part]
        print(short(part))
        for k, v in sorted(s.items()):
            print('   %-22s dSlice %+6.1f  dCPD %s  n=%d'
                  % ('%s vs %s' % k, v[0],
                     ('%+6.1f' % v[1]) if v[1] is not None else '   --', v[2]))

    # ---------------- headline numbers per family ----------------------
    def fam(pred, arm, base, i):
        v = [summary[p][(arm, base)][i] for p in parts
             if pred(p) and summary[p][(arm, base)][2]]
        return fmt(avg(v)) if v else '??\\%'

    def us(p):
        return p.startswith(('xczu', 'xcku', 'xcvu'))

    def s7(p):
        return not us(p)

    for tag, pred in (('us', us), ('sv', s7)):
        m(tag + 'dslicegain', fam(pred, 'sfd', 'vivado_area', 0))
        m(tag + 'dcpd', fam(pred, 'sfd', 'vivado_area', 1))
        m(tag + 'fslicegain', fam(pred, 'sff', 'vivado_area', 0))
        m(tag + 'fcpd', fam(pred, 'sff', 'vivado_area', 1))

    # min--max over a family, e.g. \svDipS = "30--31\%": family sv is the
    # three added 7-series devices, us the UltraScale+ devices
    fams = {'sv': [p for p in parts if s7(p) and p != v7],
            'us': [p for p in parts if us(p)]}
    for ftag, fparts in fams.items():
        for arm, atag in (('sfd', 'D'), ('sff', 'F')):
            for base, btag in (('vivado_area', 'ip'), ('vivado_speed', 'sp'),
                               ('ilp', 'ilp'), ('ilplat', 'lat'),
                               ('best', 'best')):
                for i, mtag in ((0, 'S'), (1, 'C')):
                    vals = [summary[p][(arm, base)][i] for p in fparts
                            if summary[p][(arm, base)][2]
                            and summary[p][(arm, base)][i] is not None]
                    name = '%s%s%s%s' % (ftag, atag, btag, mtag)
                    if not vals:
                        m(name, '??\\%')
                        continue
                    lo = '%.0f' % min(abs(v) for v in vals)
                    hi = '%.0f' % max(abs(v) for v in vals)
                    m(name, (lo if lo == hi else lo + '--' + hi) + '\\%')

    at = os.path.join(RES, 'anytime_sfd16.json')
    if os.path.exists(at):
        with open(at) as fh:
            rec = json.load(fh)
        # the objective is slices + 1e-4 * sites, so its integer part is the
        # slice count and a bound b excludes every count below ceil(b - 0.03)
        fin = int(rec['trace'][-1]['obj'])
        first = next(t for t in rec['trace'] if int(t['obj']) == fin)
        lower = int(math.ceil(rec['trace'][-1]['bound'] - 0.03))
        m('anytimetext', ('At $W{=}16$, the solver reaches its final '
                          '%d-slice incumbent after %.0f\\,s of the '
                          '%.0f-second budget; the remaining time only '
                          'raises the bound, which excludes solutions below '
                          '%d slices.') % (fin, first['t'], rec['time_limit'],
                                           lower))
    else:
        m('anytimetext', '')

    with open(os.path.join(paper, 'results_cr.tex'), 'w') as fh:
        fh.write('% camera-ready additions, generated by flow/mk_cr.py\n')
        fh.write('\n'.join(mac) + '\n')
    tab_devices(parts, summary, os.path.join(paper, 'tab_devices.tex'))
    return summary


NAMES = {'xc7vx330tffg1157-3': ('Virtex-7', '-3'),
         'xc7a100tcsg324-1': ('Artix-7', '-1'),
         'xc7z020clg400-1': ('Zynq-7000', '-1'),
         'xc7k325tffg900-2': ('Kintex-7', '-2'),
         'xczu7ev-ffvc1156-2-e': ('Zynq US+', '-2'),
         'xcku5p-ffvb676-2-e': ('Kintex US+', '-2')}


def tab_devices(parts, summary, path):
    cols = (('sfd', 'vivado_area'), ('sff', 'vivado_area'),
            ('sfd', 'ilp'), ('sff', 'ilplat'))
    L = [r'% generated by flow/mk_cr.py',
         r'\begin{table}[t]', r'\centering',
         r'\caption{Average change [\%] of \SF{} on six devices.}',
         r'\label{tab:devices}', r'\scriptsize',
         r'\setlength{\tabcolsep}{3.2pt}',
         r'\begin{tabular}{lrrrrrrrr}', r'\toprule',
         r' & \multicolumn{2}{c}{D vs.\ IP} & \multicolumn{2}{c}{F vs.\ IP}'
         r' & \multicolumn{2}{c}{D vs.\ ILP} & \multicolumn{2}{c}{F vs.\ ILP}'
         r'\\',
         r'\cmidrule(lr){2-3}\cmidrule(lr){4-5}\cmidrule(lr){6-7}'
         r'\cmidrule(lr){8-9}',
         r'Device & Sl. & CPD & Sl. & CPD & Sl. & CPD & Sl. & CPD\\',
         r'\midrule']
    order = [p for p in NAMES if p in parts]
    for i, p in enumerate(order):
        if i and p.startswith('xczu') and not order[i - 1].startswith('xczu'):
            L.append(r'\midrule')
        name, sg = NAMES[p]
        cells = []
        for k in cols:
            ds, dd, n = summary[p][k]
            cells += (['%+.0f' % ds, '%+.0f' % dd] if n else ['--', '--'])
        L.append('%s (%s) & %s\\\\' % (name, sg, ' & '.join(cells)))
    L += [r'\bottomrule', r'\end{tabular}', r'\end{table}']
    with open(path, 'w') as fh:
        fh.write('\n'.join(L) + '\n')


if __name__ == '__main__':
    main()

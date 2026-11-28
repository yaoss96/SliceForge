"""Structural Verilog emission for a SliceForge netlist."""

from .netlist import ZERO, ONE


def _expand(tt, k, width):
    """Lift a truth table over k inputs to one over `width` inputs.

    The unused inputs are tied to zero in the instantiation, so the extra
    entries are don't-cares; replicating keeps the constant recognisable.
    """
    out = 0
    mask = (1 << k) - 1 if k else 0
    for v in range(1 << width):
        if (tt >> (v & mask)) & 1:
            out |= 1 << v
    return out


def emit_verilog(nl, path, module, loc=None, slices=None, uset='sf', P=4):
    """Structural Verilog; with `loc`/`slices` the modelled packing is written
    into the netlist as a relatively placed macro so the implementation tool
    reproduces it instead of inventing its own.  P = 8 targets UltraScale+,
    whose slices couple eight LUT sites to one CARRY8."""
    Wa, Wb, N = nl.Wa, nl.Wb, nl.N
    site_at = {}
    if slices:
        for sl in slices:
            for k, s in enumerate(sl.sites):
                if s is not None:
                    site_at[(sl.x, sl.y, k)] = s

    def rloc(obj):
        if not loc:
            return ''
        xy = loc.get(id(obj))
        if xy is None:
            return ''
        return '(* RLOC = "X%dY%d", U_SET = "%s" *) ' % (xy[0], xy[1], uset)

    L = []
    L.append('// SliceForge: ILP-based slice-granular multiplier')
    L.append('// %d x %d, %d LUT sites, %d CARRY%d'
             % (Wa, Wb, nl.n_sites, nl.n_carry, P))
    L.append('module %s (' % module)
    L.append('  input  wire [%d:0] a,' % (Wa - 1))
    L.append('  input  wire [%d:0] b,' % (Wb - 1))
    L.append('  output wire [%d:0] r);' % (N - 1))

    wires = []
    for s in nl.sites:
        for w in (s.out6, s.out5):
            if w:
                wires.append(w)
    for c in nl.carries:
        for (_, _, sout, cout) in c.stages:
            wires += [w for w in (sout, cout) if w]
    for w in wires:
        L.append('  wire %s;' % w)

    for s in nl.sites:
        pins = list(s.pins)
        if s.o5 is not None:
            k = len(pins)
            init = ((_expand(s.o6, k, 5) & 0xFFFFFFFF) << 32) | \
                   (_expand(s.o5, k, 5) & 0xFFFFFFFF)
            pins = pins + [ZERO] * (5 - k) + [ONE]
            L.append("  %sLUT6_2 #(.INIT(64'h%016X)) u%d (.O6(%s), .O5(%s),"
                     % (rloc(s), init, s.idx, s.out6, s.out5 or ''))
        else:
            k = len(pins)
            init = _expand(s.o6, k, 6)
            pins = pins + [ZERO] * (6 - k)
            L.append("  %sLUT6 #(.INIT(64'h%016X)) u%d (.O(%s),"
                     % (rloc(s), init, s.idx, s.out6))
        L.append('    .I0(%s), .I1(%s), .I2(%s), .I3(%s), .I4(%s), .I5(%s));'
                 % tuple(pins))

    for ci, c in enumerate(nl.carries):
        sig_s, sig_d, outs, cos = [], [], [], []
        for k in range(P):
            if k < len(c.stages):
                site, di, sout, cout = c.stages[k]
                sig_s.append(site.out6)
                sig_d.append(di)
                outs.append(sout)
                cos.append(cout)
            else:
                pad_o = '%s_pad_o%d' % (c.name, k)
                pad_c = '%s_pad_c%d' % (c.name, k)
                L.append('  wire %s, %s;' % (pad_o, pad_c))
                # A stage the chain does not use still has its S input welded
                # to the O6 of the LUT site at that position, so whatever tile
                # was packed there drives it; its outputs stay dangling.
                xy = loc.get(id(c)) if loc else None
                filler = site_at.get((xy[0], xy[1], k)) if xy else None
                sig_s.append(filler.out6 if filler else ZERO)
                sig_d.append(ZERO)
                outs.append(pad_o)
                cos.append(pad_c)
        ci = c.ci if c.ci != ZERO else "1'b0"
        if P == 8:
            L.append('  %sCARRY8 #(.CARRY_TYPE("SINGLE_CY8")) %s ('
                     % (rloc(c), c.name))
            L.append('    .CO({%s}), .O({%s}),'
                     % (','.join(reversed(cos)), ','.join(reversed(outs))))
            L.append('    .CI(%s), .CI_TOP(1\'b0), .DI({%s}), .S({%s}));'
                     % (ci, ','.join(reversed(sig_d)),
                        ','.join(reversed(sig_s))))
            continue
        L.append('  %sCARRY4 %s (' % (rloc(c), c.name))
        L.append('    .CO({%s}), .O({%s}),'
                 % (','.join(reversed(cos)), ','.join(reversed(outs))))
        L.append('    .CI(%s), .CYINIT(1\'b0), .DI({%s}), .S({%s}));'
                 % (ci, ','.join(reversed(sig_d)),
                    ','.join(reversed(sig_s))))

    for j in range(N):
        L.append('  assign r[%d] = %s;' % (j, nl.result[j]))
    L.append('endmodule')
    with open(path, 'w') as fh:
        fh.write('\n'.join(L) + '\n')
    return path

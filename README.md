# SliceForge

**ILP-based slice-granular multiplier synthesis for FPGAs.**

Optimising an FPGA multiplier for LUT count optimises a proxy the device does
not allocate. A 7-series slice couples its four LUT sites to one carry chain
and a fixed output budget, so a LUT-optimal netlist is not slice-optimal.
SliceForge derives its tile library from those coupling rules, solves a single
integer program whose objective is *occupied slices* rather than LUTs, and
emits the packing it assumed — as RLOC-annotated Verilog that the vendor
packer reproduces rather than rediscovers.

## Requirements

| | |
|---|---|
| Python | 3.9+ |
| [Gurobi](https://www.gurobi.com/) | 10+ with `gurobipy`; free academic licence works |
| Vivado | only for the area/delay measurements and RTL simulation, not for synthesis of the netlist itself |

```bash
pip install -r requirements.txt
```

Vivado is located through environment variables, defaulting to whatever is on
`PATH`:

```bash
export VIVADO=/opt/Xilinx/Vivado/2025.2/bin/vivado     # or vivado.bat on Windows
export XVLOG=... XELAB=... XSIM=...                    # only for flow/rtl_verify.py
```

## Quick start

Synthesise an 8×8 multiplier and write the Verilog plus a JSON solution report:

```bash
python -m sliceforge.run --W 8 --out rtl/
```

Useful flags:

| flag | meaning |
|---|---|
| `--W N` / `--Wa N --Wb M` | square or rectangular operands |
| `--chain-mode dense\|fast` | the dense carry tile (fewer slices) or the fast one (shorter path) |
| `--objective slice\|lut` | minimise occupied slices, or LUTs for an ablation baseline |
| `--time-limit S` | Gurobi time limit, default 600 s |
| `--no-rloc` | emit without RLOC/U_SET placement constraints |
| `--S k` | compressor stage budget, default 3 |

Every run self-checks: the solver's netlist is simulated against `a*b`
exhaustively for `Wa+Wb <= 16` and with corners plus 20 000 random vectors
above that, before any Verilog is written.

## Layout

```
sliceforge/          the solver
  tiles.py           the SliceTile library derived from the slice rules
  ilp.py             the slice-granular integer program
  netlist.py         solution -> netlist, plus the reference simulator
  pack.py            site and slice assignment
  emit.py            Verilog emission with RLOC / U_SET
  run.py             command line: solve, build, verify, emit
flow/                experiment drivers (not needed to use the tool)
  bench.py           Vivado harness: wrapper generation, batch runs, metrics
  experiments.py     the paper's experiment matrix
  rtl_verify.py      re-verifies the emitted Verilog in Vivado's simulator
  gen_*.py           generators for the baselines, ablations and sweeps
  run_accel.py       the CNN accelerator case study
  *.tcl              Vivado synthesis / implementation scripts
rtl/                 the netlists reported in the paper
results/             the measurements those runs produced, as JSON
```

## Reproducing the paper

`flow/experiments.py` drives the full matrix and writes `results/*.json`. Two
comparisons need third-party sources that are not redistributed here:

- the Baugh–Wooley baseline, expected under the path `experiments.py` names;
- SMApproxLib, likewise;
- the DNNWeaver-derived accelerator for `flow/gen_accel.py`, whose location is
  taken from `$DNNW` (default `third_party/dnnweaver2`).

Fetch those from their own repositories before running the corresponding
drivers. Everything under `sliceforge/` runs without them.

## Citation

> SliceForge: ILP-Based Slice-Granular Multiplier Synthesis for FPGAs.

## License

MIT — see [`LICENSE`](LICENSE).

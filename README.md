# 220 V to 35 V step-down transformer

We designed, wound and assembled a single-phase transformer in our third year of Electrical and Electronic Engineering at East Delta University. Our target was **35 V AC at 4 A (140 VA)** from a 220 V, 50 Hz supply. We recorded **35.76 V with the secondary open**. The available records leave the voltage at 4 A unresolved.

<p align="center">
  <img src="Images/assembly.png" width="415" alt="Our assembled transformer standing upright with the winding beside the laminated steel core">
  <img src="Images/core-stack.png" width="402" alt="Second view of our transformer showing stacked laminations, through bolts and sleeved wire leads">
</p>

*Two views of our prototype. The dark edges are the stacked steel laminations. The white bobbin holds the windings.*

## Design and construction

| Part | Team design | Engineering purpose |
|---|---|---|
| EI core | Laminated grain-oriented steel, 3.2 × 4.0 cm section | Carries alternating flux between windings |
| Primary | 722 turns, 24 SWG enamelled copper | Sets the nominal volts per turn at 50 Hz |
| Secondary | 115 design turns, 17 SWG enamelled copper | Thicker conductor for the higher secondary current |
| Insulation and support | Bobbin, kraft paper, polyester film, varnish and clamps | Separates layers and supports the winding assembly |

<p align="center">
  <img src="Images/bobbin.png" width="330" alt="Gold-coloured enamelled copper wire wound on a white bobbin">
  <img src="Images/winding-detail.png" width="370" alt="Close-up of the copper turns and lead before core assembly">
</p>

*Our winding photographs before final assembly. The photos show the bobbin and copper layers. They do not establish a turn count.*

The primary establishes an alternating magnetic flux. Both windings link that flux, so each turn develops approximately the same RMS voltage. The team used 3.28 turns per volt. Rounding the products gives 722 primary turns and 115 secondary turns.

## What the tests tell us

| Test | Recorded result | Interpretation |
|---|---|---|
| Open circuit | 35.76 V secondary, 3 W input | The secondary voltage is 0.72 V above the ideal 115-turn prediction at 220 V. The reported excitation voltage differs between pages. |
| Short circuit | 30 V, 0.91 A primary, 25 W input | The loss applies to the recorded test current. Its relationship to 4 A secondary current needs confirmation. |

![MATLAB comparison of ideal voltages for 105 and 115 turns and the reported open-circuit reading](Results/voltage-check.png)

The design sheet and slides specify **115 turns**. The construction paragraph says **105**. The recorded voltage is closer to the 115-turn calculation. We retain both entries because we lack a winding log. The [test review](Docs/test-review.md) also explains the conflicting primary voltages and why the original 80% estimate requires qualification.

## Explore the project

- [Construction record](Hardware/construction.md) and [materials list](Hardware/materials.csv)
- [Original reported readings](Results/reported.csv) and [calculated quantities](Results/calculated.csv)
- [MATLAB analysis](MATLAB/transformer_review.m) and [verification script](Tests/check_review.m)
- [Source register and limitations](Docs/sources.md)

From the repository root in MATLAB R2024a, run the following commands to regenerate the chart and table and check the calculations. No physical equipment is needed.

```matlab
addpath('MATLAB','Tests')
check_review
```

[MagnaCore-MK10](https://github.com/ABFoysal/MagnaCore-MK10) is the companion simulation study of this design. It explores assumed load conditions in LTspice. The measurements here come from the original student records.

**Project team** — Md. Abu Barkat, Adil Chowdhury and Abul Bashar Foysal, Department of EEE, East Delta University, Chittagong, Bangladesh.

This repository documents a student prototype. It contains no verified insulation, thermal or continuous-duty rating. The photographs are an assembly record. Do not use them as mains wiring instructions.

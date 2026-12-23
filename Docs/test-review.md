# Rechecking the student test record

[Reported values](../Results/reported.csv) / [Calculated values](../Results/calculated.csv) / [MATLAB source](../MATLAB/transformer_review.m)

## 1. Design target

35 V × 4 A gives **140 VA**. At unity power factor that would correspond to 140 W delivered if both terminal values were achieved simultaneously. The ideal input current at 220 V is 140 / 220 ≈ 0.636 A. This accounts for the approximately 0.64 A on slide 6. Real current also depends on losses and excitation.

## 2. Open-circuit reading

For a common flux and negligible winding drops, the RMS voltage ratio follows the turns ratio. With 722 primary turns we obtain the following estimates.

| Secondary turns | Source | Ideal secondary at 220 V |
|---:|---|---:|
| 105 | Report, construction paragraph | 31.99 V |
| 115 | Slides 4 and 6, report design calculation | 35.04 V |

The team recorded 35.76 V. Relative to the nominal 35 V target this is +2.17%. Voltage regulation needs a corresponding loaded voltage at the same excitation and specified load power factor. This difference alone cannot determine it.

Report page 3 gives 220 V on the primary. Page 4 lists 30 V under the open-circuit heading alongside 0.2 A, 35.76 V and 3 W. At 30 V applied to the stated primary, 115 turns would give approximately 4.78 V. The source conflict prevents a dependable excitation-branch calculation. Both CSV entries refer to the same reported observation.

## 3. Short-circuit result

Assuming that 30 V, 0.91 A and 25 W refer to the same primary-side test point and that the excitation current is negligible, the approximate series parameters referred to that side are

```text
|Zeq| = Vsc / Isc                  = 32.97 Ω
 Req  = Psc / Isc²                 = 30.19 Ω
 Xeq  = sqrt(|Zeq|² − Req²)        = 13.24 Ω
```

At the design turns ratio, 0.91 A primary corresponds to roughly 5.71 A secondary in the ideal current transformation. This differs from the 4 A target. The slide describes 25 W as copper loss. Treat it as test-point input power until the meter connections, test current and temperature are established.

## 4. Why the efficiency numbers differ

The student report adds 3 W and 25 W. Even if those losses applied at the same operating point, the definition of the 140 W figure changes the result.

| Assumption | Arithmetic | Efficiency |
|---|---|---:|
| 140 W input, as in the report calculation | (140 − 28) / 140 | 80.00% |
| 140 W delivered, as in the presentation conclusion | 140 / (140 + 28) | 83.33% |

Both are conditional examples. Neither establishes measured full-load efficiency. A conclusive record would include simultaneous real input and output powers, loaded secondary voltage and current, power factor, winding temperature and instrument uncertainties.

## 5. Relationship to MagnaCore

The [companion study](https://github.com/ABFoysal/MagnaCore-MK10) assumes a 25 W copper loss at 4 A to examine voltage regulation. The historical record does not establish that current basis. Its simulated terminal voltage should be compared only with data taken under matching conditions.

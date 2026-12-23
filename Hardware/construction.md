# Workshop record

[Project overview](../README.md) / [Materials](materials.csv) / [Design inputs](design.csv)

## Selecting the core

The group selected an EI stack with a 3.2 cm × 4.0 cm centre section. Its gross area is 12.8 cm². The calculation sheet uses the workshop rule 42 / 12.8 ≈ 3.28 turns per volt for this 50 Hz design. The constant belongs to that rule of thumb. It is not a material specification.

For a sinusoidal voltage, the approximate peak flux density follows from the transformer EMF equation,

```text
A_gross = 12.8 × 10⁻⁴ m²
B_peak ≈ V₁ / (4.44 f N₁ A_gross) = 1.07 T
```

The actual magnetic cross-section depends on the lamination stacking factor. A smaller effective area raises the estimate. We have no measured stacking factor or B-H curve for this core.

## Winding and assembly

The team prepared an insulated bobbin and wound the 24 SWG primary in layers. The project notes describe kraft paper between layers and an insulating barrier before the secondary. The secondary used thicker 17 SWG wire. The two sizes use Standard Wire Gauge (SWG).

| Winding detail | Assembly detail |
|---|---|
| ![Copper winding](../Images/winding-detail.png) | ![Clamped stack](../Images/core-stack.png) |

After wrapping the windings, we interleaved the E and I laminations, aligned the stack and secured it with clamps. The presentation records varnish as the final finish. The photographs show the core edges, through bolts and lead sleeves.

## What the build record cannot establish

The original documents give no measured wire lengths, winding resistance at a known temperature, insulation test readings or temperature-rise series. The material list records the team’s choices. It cannot certify current capacity or insulation performance. The [test review](../Docs/test-review.md) distinguishes the original specifications from the later calculations.

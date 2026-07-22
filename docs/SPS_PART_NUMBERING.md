# Staggered Polygon Stack Part Number

The part number is the name assigned to a saved OpenSCAD Customizer preset. It is entered once when the preset is created with the **+** button. OpenSCAD does not need to generate or validate the part number.

## Shape designators

```text
SPSR  Staggered Polygon Stack — rounded rectangle
SPSP  Staggered Polygon Stack — rounded regular polygon
```

A four-sided regular polygon uses `SPSP4`. A rounded rectangle, including a square defined by independent width and depth settings, uses `SPSR`.

## Rounded rectangle format

```text
SPSR{width}X{depth}C{cornerRadius}P{perimeterSpan}W{wallSpan}N{wallSpans}T{traceWidth}H{layerHeight}L{layers}
```

## Regular polygon format

```text
SPSP{sides}S{nominalSize}C{cornerRadius}P{perimeterSpan}W{wallSpan}N{wallSpans}T{traceWidth}H{layerHeight}L{layers}
```

## Encoding rules

| Part-number field | Customizer source | Encoding |
|---|---|---|
| `width` | `lab_outside_width` | millimetres × 10 |
| `depth` | `lab_outside_depth` | millimetres × 10 |
| `sides` | `lab_polygon_side_count` | side count, 4 through 12 |
| `nominalSize` | `lab_polygon_nominal_outside_size` | millimetres × 10 |
| `cornerRadius` | corner-radius setting | millimetres × 10 |
| `perimeterSpan` | perimeter clear-span setting | millimetres × 10 |
| `wallSpan` | wall clear-span setting | millimetres × 10 |
| `wallSpans` | wall span-count setting | clear spans through the wall |
| `traceWidth` | active trace/process width | millimetres × 100 |
| `layerHeight` | deposited layer-height setting | millimetres × 100 |
| `layers` | deposited layer-count setting | deposited layer count |

Examples:

```text
100.0 mm → 1000
80.0 mm  → 800
20.0 mm  → 200
6.0 mm   → 60
0.80 mm  → 80
0.20 mm  → 20
3 spans  → 3
8 layers → 8
```

The field letters separate the values, so leading zeroes are not required.

## Nominal polygon size

For a regular polygon, `nominalSize` is twice the outside apothem.

- For an even-sided polygon, this is the literal outside across-flats measurement.
- For an odd-sided polygon, it is an apothem-based nominal size and is not the maximum face-to-vertex envelope.

## Rounded rectangle example

```text
SPSR1000X800C200P60W60N3T80H20L8
```

This identifies:

```text
100.0 × 80.0 mm outside size
20.0 mm corner radius
6.0 mm requested perimeter clear span
6.0 mm wall clear span
3 clear spans through the wall
0.80 mm trace width
0.20 mm deposited layer height
8 deposited layers
```

## Regular polygon example

```text
SPSP5S1000C200P60W60N3T80H20L8
```

This identifies:

```text
5-sided rounded regular polygon
100.0 mm nominal outside size
20.0 mm corner radius
6.0 mm requested perimeter clear span
6.0 mm wall clear span
3 clear spans through the wall
0.80 mm trace width
0.20 mm deposited layer height
8 deposited layers
```

## Excluded settings

The part number does not include:

- seam face;
- first-layer orientation;
- path diagnostics or render mode;
- filament type or color;
- printer or slicer settings;
- load capacity;
- photographs or test results.

These describe manufacturing, display, or a physical artifact rather than the immutable finished geometry identified by the preset.

## Naming rule

Any change to shape family, outside size, side count, corner radius, requested perimeter span, wall span, wall span count, trace width, deposited layer height, or deposited layer count creates a different part number. Identical geometry keeps the same part number regardless of how many artifacts are printed or tested.

# Architecture

## Workbench routing

Each executable wrapper assigns Customizer-visible values and includes
`main.scad`.

```text
Customizer wrapper
        ↓
config/defaults.scad
        ↓
workbench-specific registry
        ↓
validation and reporting
        ↓
native path and geometry implementation
```

The executable wrappers are:

```text
workbenches/laboratory.scad
workbenches/regular-polygon.scad
workbenches/catalog.scad
```

`default.scad` is the maintainer-oriented route.

The rounded rectangle and rounded regular polygon have separate Customizer
wrappers, schemas, mathematics, paths, validation, and reporting. This keeps
each interface focused and prevents irrelevant parameters from appearing in
the Customizer.

## Independent copy

Polygon Stack adopts the proven Grid Stack organization by copying and
adapting generic infrastructure. It does not load files from Grid Stack. This
prevents changes in either repository from altering the other project.

## Geometry boundary

No Grid Stack rectangular path generator is copied into Polygon Stack.
Polygon profiles, rounded corners, wall spans, seam handling, and deposited
paths are native Polygon Stack implementations.

## Promotion boundary

Laboratory records are mutable. Named Customizer presets retain useful
parameter sets. Catalog records will reference accepted immutable Polygon
Stack objects after physical testing.

## Geometry and manufacturing boundary

Polygon Stack Laboratory specifications describe geometry only. Trace width,
deposited layer height, layer count, wall spans, and shape dimensions remain
direct geometric inputs and are not restricted by a qualified material,
nozzle, or process-profile registry.

Material, nozzle, filament type and color, slicer settings, measured strength,
load capacity, photographs, and other physical evidence belong to printed
artifact and manufacturing records associated with a saved geometric part.
They do not alter the immutable geometry encoded by the named Customizer
preset and part number.


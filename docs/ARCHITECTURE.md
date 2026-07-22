# Architecture

## Workbench routing

Each executable wrapper assigns Customizer-visible values and includes `main.scad`.

```text
Customizer wrapper
        ↓
config/defaults.scad
        ↓
workbench-specific registry
        ↓
validation and reporting
```

The initial wrappers are:

```text
workbenches/laboratory.scad
workbenches/catalog.scad
```

`default.scad` is the maintainer-oriented route.

## Independent copy

Polygon Stack adopts the proven Grid Stack organization by copying and adapting generic infrastructure. It does not load files from Grid Stack. This prevents changes in either repository from altering the other project.

## Geometry boundary

No Grid Stack rectangular path generator is copied into Polygon Stack. Polygon profiles, rounded corners, wall spans, seam handling, and deposited paths will be native Polygon Stack implementations.

## Promotion boundary

Laboratory records are mutable. Catalog records will reference accepted immutable Polygon Stack objects after physical testing. Batch 001 reserves this separation without implementing promotion.

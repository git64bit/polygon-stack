# Polygon Stack

Polygon Stack is an independent OpenSCAD project for staggered, continuous-path walls formed around polygons with controlled straight sections and rounded corners.

## Batch 001 scope

Batch 001 establishes the project structure and development discipline only. It deliberately contains no printable polygon-wall geometry.

Open these entry points directly:

```text
workbenches/laboratory.scad   mutable development route
workbenches/catalog.scad      read-only accepted-object route
default.scad                  maintainer route
```

Each entry point currently validates routing and reports the selected project.

## Independence

The organizational pattern was copied from the released Grid Stack project, then renamed and reduced for Polygon Stack. Polygon Stack does not `use`, `include`, import, or otherwise depend on the Grid Stack repository. Copied files are native Polygon Stack files and may evolve independently.

## Intended workflow

```text
discuss geometry contract
        ↓
implement one small batch
        ↓
upload delta ZIP
        ↓
F5 test in OpenSCAD
        ↓
push and provide commit SHA
        ↓
reconcile before the next batch
```

The first geometry batch will define the rounded-polygon profile contract before introducing a printable wall path.

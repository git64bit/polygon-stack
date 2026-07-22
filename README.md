# Polygon Stack

Polygon Stack is an independent OpenSCAD project for staggered, continuous-path walls formed around polygons with controlled straight sections and rounded corners.

## Batch 002 scope

Batch 002 introduces the first printable Laboratory geometry: a rounded rectangle with one clear span through the wall.

Open these entry points directly:

```text
workbenches/laboratory.scad   mutable rounded-rectangle wall
workbenches/catalog.scad      read-only accepted-object route
default.scad                  maintainer route
```

The Laboratory alternates two continuous deposited paths:

```text
PERIMETER    outer contour → seam crossing → inner contour
CROSS_WALL   repeated wall crossings joined around the perimeter
```

Every layer rests directly on the prior layer. The selected straight face contains the start/end seam. The requested perimeter clear span is treated as a target; the complete closed perimeter is divided into the nearest whole number of equal bays, so no seam bay or quadrant receives the remainder.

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

Multiple spans through the wall and non-rectangular polygons remain deferred.

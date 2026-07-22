# Polygon Stack

Polygon Stack develops grid-like deposited paths around enclosed polygonal
walls. It is an independent OpenSCAD project derived from lessons learned in
Grid Stack, without a runtime dependency on Grid Stack.

## Workbenches

Open these entry points directly:

```text
workbenches/laboratory.scad       mutable rounded rectangle
workbenches/regular-polygon.scad  mutable regular 4–12 sided polygon
workbenches/catalog.scad          read-only accepted-object route
default.scad                      maintainer route
```

Both Laboratory generators alternate two continuous deposited paths:

```text
PERIMETER    successive wall rails traversed in alternating directions
CROSS_WALL   full wall crossings joined around the perimeter
```

A wall with `N` clear spans has `N + 1` deposited rails. Every layer remains
one continuous path and rests directly on the prior layer. The requested
perimeter clear span is a target; the complete closed perimeter is divided
into the nearest even whole number of equal bays. This even-bay rule applies
to both rounded rectangles and regular polygons so cross-wall alternation
closes correctly at the seam.

The regular-polygon Workbench supports side counts `4` through `12`. Its
nominal outside size is twice the outside apothem. For even-sided polygons
this equals the outside across-flats measurement. For odd-sided polygons it is
an apothem-derived nominal size rather than a maximum envelope. Each polygon
retains a straight face section for controlled seam placement.

## Independence

The organizational pattern was copied from the released Grid Stack project,
then renamed and reduced for Polygon Stack. Polygon Stack does not `use`,
`include`, import, or otherwise depend on the Grid Stack repository. Copied
files are native Polygon Stack files and may evolve independently.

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
save useful geometry as a named Customizer preset
        ↓
push and provide commit SHA
        ↓
reconcile before the next batch
```

# Polygon Stack

Polygon Stack is an independent OpenSCAD project for staggered, continuous-path walls formed around polygons with controlled straight sections and rounded corners.

## Batch 003 scope

Batch 003 extends the rounded-rectangle Laboratory geometry from one clear span to any positive whole number of clear spans through the wall.

Open these entry points directly:

```text
workbenches/laboratory.scad   mutable rounded-rectangle wall
workbenches/catalog.scad      read-only accepted-object route
default.scad                  maintainer route
```

The Laboratory alternates two continuous deposited paths:

```text
PERIMETER    successive wall rails traversed in alternating directions
CROSS_WALL   full wall crossings joined around the perimeter
```

A wall with `N` clear spans has `N + 1` deposited rails. Every layer remains one continuous path and rests directly on the prior layer. The requested perimeter clear span remains a target; the complete closed perimeter is divided into the nearest whole number of equal bays.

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

Regular non-rectangular polygons remain deferred.

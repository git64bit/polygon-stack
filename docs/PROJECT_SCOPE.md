# Project scope

Polygon Stack develops continuous deposited paths around polygonal
enclosures.

## Rounded rectangle

The rounded rectangle is controlled by independent outside width and outside
depth, outside corner radius, trace width, perimeter clear span, through-wall
clear span, and through-wall span count.

## Rounded regular polygon

The regular-polygon generator supports side counts `4` through `12`:

```text
4   tetragon / square
5   pentagon
6   hexagon
7   heptagon
8   octagon
9   nonagon
10  decagon
11  hendecagon
12  dodecagon
```

Nominal outside size is defined as twice the outside apothem. For even-sided
polygons this equals the outside across-flats measurement. For odd-sided
polygons it is an apothem-derived nominal size, not the maximum face-to-vertex
envelope. Rounded corners are tangent to retained straight face sections,
allowing the seam to remain
on a selected recessed face rather than on a fully circular contour.

Overall size, corner radius, and through-wall span count naturally limit the
possible inner profile. Validation protects only the basic geometric domain;
the Laboratory does not aggressively qualify unusual positive combinations.
Useful objects are retained as named Customizer presets.

## Shared wall grammar

A wall with `N` through-wall clear spans contains `N + 1` deposited perimeter
rails. Deposited layers alternate between:

- a perimeter-dominant path that traverses every rail in alternating
  directions and joins adjacent rails at the selected seam face;
- a cross-wall-dominant path that crosses every rail at each perimeter
  station and advances around the perimeter on alternating outer and inner
  rails.

Straight face sections remain available for controlled seam placement. The
project does not begin from a mathematically complete circle.

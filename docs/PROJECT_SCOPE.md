# Project scope

Polygon Stack develops continuous deposited paths around polygonal enclosures.

The first implemented profile is a rounded rectangle. Its finished outside width, outside depth, corner radius, trace width, perimeter clear span, through-wall clear span, and through-wall span count are controlled by the Laboratory Customizer.

A wall with `N` through-wall clear spans contains `N + 1` deposited perimeter rails. Deposited layers alternate between:

- a perimeter-dominant path that traverses every rail in alternating directions and joins adjacent rails at the selected seam face;
- a cross-wall-dominant path that crosses every rail at each perimeter station and advances around the perimeter on alternating outer and inner rails.

The intended progression expands from this multi-span rounded rectangle to regular polygons such as pentagons, hexagons, octagons, and higher-order forms. Straight face sections remain available for controlled seam placement; the project does not begin from a mathematically complete circle.

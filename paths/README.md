# Paths

`rounded_rectangle_wall.scad` owns the rounded-rectangle wall grammar.

`regular_polygon_wall.scad` owns the rounded regular-polygon wall grammar for
side counts four through twelve.

Each generator provides:

- a perimeter-dominant path that traverses every rail in alternating
  directions;
- a cross-wall-dominant path that crosses every rail at equal perimeter
  stations.

The requested perimeter clear span is a target. The complete outer centerline
perimeter is divided into the nearest even whole number of equal bays.

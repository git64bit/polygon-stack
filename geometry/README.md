# Geometry

Polygon Stack geometry converts continuous XY point paths into printable
deposited traces.

- `rounded_rectangle_stack.scad` alternates paths around a rounded rectangle.
- `regular_polygon_stack.scad` alternates paths around a rounded regular
  polygon with four through twelve sides.

A wall with `N` clear spans contains `N + 1` deposited perimeter rails. Every
layer is one continuous path and rests directly on the preceding layer.

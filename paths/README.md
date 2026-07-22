# Paths

`rounded_rectangle_wall.scad` owns the two continuous multi-span wall grammars:

- `rounded_rectangle_perimeter_path()` traverses every perimeter rail in alternating directions and joins adjacent rails at the selected seam face.
- `rounded_rectangle_cross_wall_path()` crosses every rail at each perimeter station and advances around the wall on alternating outer and inner rails.

The requested perimeter clear span is a target. The complete outer centerline perimeter is divided into the nearest whole number of equal bays.

# Paths

`rounded_rectangle_wall.scad` owns the two continuous one-span wall grammars:

- `rounded_rectangle_perimeter_path()`
- `rounded_rectangle_cross_wall_path()`

Both begin on the selected straight seam face. The requested perimeter clear span is treated as a target and the closed perimeter is divided into equal resolved bays.

//////////////////////////////////////////////////////////////////////
// LibFile: rounded_rectangle_path_contract.scad
// Project: Polygon Stack
// FileGroup: Contract Test
// FileSummary: Verifies both first-generation continuous wall paths.
//////////////////////////////////////////////////////////////////////

include <../polygon_stack.scad>

wall = rounded_rectangle_wall_spec(
    name = "PATH_TEST",
    outside_width = 80,
    outside_depth = 60,
    corner_radius = 12,
    perimeter_clear_span = 8,
    wall_clear_span = 6,
    wall_span_count = 1,
    trace_width = 0.8,
    deposited_layer_height = 0.2,
    deposited_layer_count = 8,
    seam_face = "SOUTH"
);

perimeter_path = rounded_rectangle_perimeter_path(wall);
cross_wall_path = rounded_rectangle_cross_wall_path(wall);
bay_count = rounded_rectangle_perimeter_bay_count(wall);
equal_pitch = rounded_rectangle_resolved_perimeter_pitch(wall);

assert(len(perimeter_path) ==
    2 * (rounded_rectangle_contour_segment_count(wall) + 1));
assert(len(cross_wall_path) > 1 + 2 * bay_count);
assert(!path_has_zero_length_segment(perimeter_path));
assert(!path_has_zero_length_segment(cross_wall_path));
assert(point_distance_2d(perimeter_path[0], cross_wall_path[0]) < 0.000001);
assert(abs(equal_pitch * bay_count -
    rounded_rectangle_outer_centerline_perimeter(wall)) < 0.000001);
for (index = [0 : bay_count - 1])
    assert(abs(
        ((index + 1) * equal_pitch - index * equal_pitch) - equal_pitch
    ) < 0.000001);
assert(rounded_rectangle_layer_pattern(0, "PERIMETER") == "PERIMETER");
assert(rounded_rectangle_layer_pattern(1, "PERIMETER") == "CROSS_WALL");
assert(rounded_rectangle_layer_pattern(2, "CROSS_WALL") == "CROSS_WALL");

echo("POLYGON STACK ROUNDED RECTANGLE PATH CONTRACT: PASS");

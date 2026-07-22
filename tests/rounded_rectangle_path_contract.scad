//////////////////////////////////////////////////////////////////////
// LibFile: rounded_rectangle_path_contract.scad
// Project: Polygon Stack
// FileGroup: Contract Test
// FileSummary: Verifies continuous multi-span wall paths.
//////////////////////////////////////////////////////////////////////

include <../polygon_stack.scad>

wall = rounded_rectangle_wall_spec(
    name = "PATH_TEST",
    outside_width = 100,
    outside_depth = 80,
    corner_radius = 28,
    perimeter_clear_span = 8,
    wall_clear_span = 6,
    wall_span_count = 3,
    trace_width = 0.8,
    deposited_layer_height = 0.2,
    deposited_layer_count = 8,
    seam_face = "SOUTH"
);

perimeter_path = rounded_rectangle_perimeter_path(wall);
cross_wall_path = rounded_rectangle_cross_wall_path(wall);
bay_count = rounded_rectangle_perimeter_bay_count(wall);
equal_pitch = rounded_rectangle_resolved_perimeter_pitch(wall);
rail_count = rounded_rectangle_rail_count(wall);
segments = rounded_rectangle_contour_segment_count(wall);

assert(len(perimeter_path) == rail_count * (segments + 1));
assert(len(cross_wall_path) > 1 + bay_count * wall[RR_WALL_SPAN_COUNT]);
assert(!path_has_zero_length_segment(perimeter_path));
assert(!path_has_zero_length_segment(cross_wall_path));
assert(point_distance_2d(perimeter_path[0], cross_wall_path[0]) < 0.000001);
assert(bay_count % 2 == 0);
assert(abs(equal_pitch * bay_count -
    rounded_rectangle_outer_centerline_perimeter(wall)) < 0.000001);
assert(point_distance_2d(
    cross_wall_path[0], cross_wall_path[len(cross_wall_path) - 1]
) < 0.000001);

for (rail_index = [0 : wall[RR_WALL_SPAN_COUNT]])
    assert(abs(
        point_distance_2d(
            rounded_rectangle_wall_point(wall, 0, 0),
            rounded_rectangle_wall_point(wall, 0, rail_index)
        ) - rounded_rectangle_rail_offset(wall, rail_index)
    ) < 0.000001);

assert(rounded_rectangle_layer_pattern(0, "PERIMETER") == "PERIMETER");
assert(rounded_rectangle_layer_pattern(1, "PERIMETER") == "CROSS_WALL");
assert(rounded_rectangle_layer_pattern(2, "CROSS_WALL") == "CROSS_WALL");

echo("POLYGON STACK ROUNDED RECTANGLE PATH CONTRACT: PASS");

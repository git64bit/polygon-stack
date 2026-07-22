//////////////////////////////////////////////////////////////////////
// LibFile: regular_polygon_path_contract.scad
// Project: Polygon Stack
// FileGroup: Contract Test
// FileSummary: Verifies continuous paths for four through twelve sides.
//////////////////////////////////////////////////////////////////////

include <../polygon_stack.scad>

for (side_count = [4 : 12]) {
    wall = rounded_regular_polygon_wall_spec(
        name = str("REGULAR_", side_count, "_PATH_TEST"),
        side_count = side_count,
        nominal_outside_size = 100,
        corner_radius = 24,
        perimeter_clear_span = 8,
        wall_clear_span = 6,
        wall_span_count = 3,
        trace_width = 0.8,
        deposited_layer_height = 0.2,
        deposited_layer_count = 8,
        seam_face_index = 0
    );

    perimeter_path = regular_polygon_perimeter_path(wall);
    cross_wall_path = regular_polygon_cross_wall_path(wall);
    bay_count = regular_polygon_perimeter_bay_count(wall);
    rail_count = regular_polygon_rail_count(wall);
    segments = regular_polygon_contour_segment_count(wall);
    seam = regular_polygon_seam_offset(wall);

    assert(len(perimeter_path) == rail_count * (segments + 1));
    assert(bay_count % 2 == 0);
    assert(len(cross_wall_path) >
        1 + bay_count * wall[RP_WALL_SPAN_COUNT]);
    assert(!path_has_zero_length_segment(perimeter_path));
    assert(!path_has_zero_length_segment(cross_wall_path));
    assert(point_distance_2d(
        perimeter_path[0], cross_wall_path[0]
    ) < 0.000001);
    assert(point_distance_2d(
        cross_wall_path[0], cross_wall_path[len(cross_wall_path) - 1]
    ) < 0.000001);

    for (rail_index = [0 : wall[RP_WALL_SPAN_COUNT]])
        assert(abs(
            point_distance_2d(
                regular_polygon_wall_point(wall, seam, 0),
                regular_polygon_wall_point(wall, seam, rail_index)
            ) - regular_polygon_rail_offset(wall, rail_index)
        ) < 0.000001);
}

assert(regular_polygon_layer_pattern(0, "PERIMETER") == "PERIMETER");
assert(regular_polygon_layer_pattern(1, "PERIMETER") == "CROSS_WALL");
assert(regular_polygon_layer_pattern(2, "CROSS_WALL") == "CROSS_WALL");

echo("POLYGON STACK REGULAR POLYGON PATH CONTRACT: PASS");

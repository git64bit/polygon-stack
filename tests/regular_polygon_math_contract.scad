//////////////////////////////////////////////////////////////////////
// LibFile: regular_polygon_math_contract.scad
// Project: Polygon Stack
// FileGroup: Contract Test
// FileSummary: Verifies apothem-based nominal sizing for every supported side count.
//////////////////////////////////////////////////////////////////////

include <../polygon_stack.scad>

for (side_count = [4 : 12]) {
    wall = rounded_regular_polygon_wall_spec(
        name = str("REGULAR_", side_count, "_MATH_TEST"),
        side_count = side_count,
        nominal_outside_size = 100,
        corner_radius = 24,
        perimeter_clear_span = 8,
        wall_clear_span = 6,
        wall_span_count = 3,
        trace_width = 0.8,
        deposited_layer_height = 0.2,
        deposited_layer_count = 8,
        seam_face_index = side_count - 1
    );

    validate_regular_polygon_wall(wall);

    assert(regular_polygon_side_count_valid(side_count));
    assert(regular_polygon_rail_count(wall) == 4);
    assert(regular_polygon_perimeter_bay_count(wall) % 2 == 0);
    assert(abs(
        regular_polygon_outer_centerline_apothem(wall)
            + wall[RP_TRACE_WIDTH] / 2
            - wall[RP_NOMINAL_OUTSIDE_SIZE] / 2
    ) < 0.000001);
    assert(abs(
        regular_polygon_resolved_perimeter_pitch(wall)
            * regular_polygon_perimeter_bay_count(wall)
            - regular_polygon_outer_centerline_perimeter(wall)
    ) < 0.000001);
    assert(regular_polygon_outer_centerline_straight_length(wall) > 0);
    assert(regular_polygon_inner_centerline_corner_radius(wall) > 0);
    assert(abs(
        regular_polygon_seam_offset(wall)
            - (
                (side_count - 1)
                    * regular_polygon_outer_centerline_block_length(wall)
                + regular_polygon_outer_centerline_straight_length(wall) / 2
            )
    ) < 0.000001);
}

assert(!regular_polygon_side_count_valid(3));
assert(!regular_polygon_side_count_valid(13));

echo("POLYGON STACK REGULAR POLYGON MATH CONTRACT: PASS");

//////////////////////////////////////////////////////////////////////
// LibFile: rounded_rectangle_math_contract.scad
// Project: Polygon Stack
// FileGroup: Contract Test
// FileSummary: Verifies resolved dimensions for one- and three-span walls.
//////////////////////////////////////////////////////////////////////

include <../polygon_stack.scad>

one_span = rounded_rectangle_wall_spec(
    name = "ONE_SPAN_MATH_TEST",
    outside_width = 80,
    outside_depth = 60,
    corner_radius = 12,
    perimeter_clear_span = 8,
    wall_clear_span = 6,
    wall_span_count = 1,
    trace_width = 0.8,
    deposited_layer_height = 0.2,
    deposited_layer_count = 8
);

three_span = rounded_rectangle_wall_spec(
    name = "THREE_SPAN_MATH_TEST",
    outside_width = 100,
    outside_depth = 80,
    corner_radius = 28,
    perimeter_clear_span = 8,
    wall_clear_span = 6,
    wall_span_count = 3,
    trace_width = 0.8,
    deposited_layer_height = 0.2,
    deposited_layer_count = 8
);

validate_rounded_rectangle_wall(one_span);
validate_rounded_rectangle_wall(three_span);

assert(round(
    rounded_rectangle_outer_centerline_perimeter(one_span)
        / rounded_rectangle_target_perimeter_pitch(one_span)
) % 2 == 1);
assert(rounded_rectangle_perimeter_bay_count(one_span) % 2 == 0);
assert(rounded_rectangle_perimeter_bay_count(one_span) == 30);

assert(rounded_rectangle_rail_count(one_span) == 2);
assert(abs(rounded_rectangle_finished_wall_thickness(one_span) - 7.6)
    < 0.000001);
assert(abs(rounded_rectangle_inner_centerline_radius(one_span) - 4.8)
    < 0.000001);

assert(rounded_rectangle_rail_count(three_span) == 4);
assert(abs(rounded_rectangle_finished_wall_thickness(three_span) - 21.2)
    < 0.000001);
assert(abs(rounded_rectangle_inner_centerline_offset(three_span) - 20.4)
    < 0.000001);
assert(abs(rounded_rectangle_inner_centerline_radius(three_span) - 7.2)
    < 0.000001);
assert(abs(rounded_rectangle_rail_offset(three_span, 2) - 13.6)
    < 0.000001);
assert(abs(
    rounded_rectangle_resolved_perimeter_pitch(three_span) *
        rounded_rectangle_perimeter_bay_count(three_span) -
        rounded_rectangle_outer_centerline_perimeter(three_span)
) < 0.000001);

south = rounded_rectangle_seam_offset(three_span);
east = rounded_rectangle_seam_offset(
    rounded_rectangle_wall_spec(
        name = "EAST_SEAM_TEST",
        outside_width = 100,
        outside_depth = 80,
        corner_radius = 28,
        perimeter_clear_span = 8,
        wall_clear_span = 6,
        wall_span_count = 3,
        trace_width = 0.8,
        deposited_layer_height = 0.2,
        deposited_layer_count = 8,
        seam_face = "EAST"
    )
);
north = rounded_rectangle_seam_offset(
    rounded_rectangle_wall_spec(
        name = "NORTH_SEAM_TEST",
        outside_width = 100,
        outside_depth = 80,
        corner_radius = 28,
        perimeter_clear_span = 8,
        wall_clear_span = 6,
        wall_span_count = 3,
        trace_width = 0.8,
        deposited_layer_height = 0.2,
        deposited_layer_count = 8,
        seam_face = "NORTH"
    )
);
assert(south == 0);
assert(east > 0);
assert(abs(north -
    rounded_rectangle_outer_centerline_perimeter(three_span) / 2)
    < 0.000001);

echo("POLYGON STACK ROUNDED RECTANGLE MATH CONTRACT: PASS");

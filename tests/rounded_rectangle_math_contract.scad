//////////////////////////////////////////////////////////////////////
// LibFile: rounded_rectangle_math_contract.scad
// Project: Polygon Stack
// FileGroup: Contract Test
// FileSummary: Verifies resolved dimensions for the default one-span wall.
//////////////////////////////////////////////////////////////////////

include <../polygon_stack.scad>

wall = rounded_rectangle_wall_spec(
    name = "MATH_TEST",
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

validate_rounded_rectangle_wall(wall);

assert(abs(rounded_rectangle_outer_centerline_width(wall) - 79.2) < 0.000001);
assert(abs(rounded_rectangle_outer_centerline_depth(wall) - 59.2) < 0.000001);
assert(abs(rounded_rectangle_outer_centerline_radius(wall) - 11.6) < 0.000001);
assert(abs(rounded_rectangle_inner_centerline_radius(wall) - 4.8) < 0.000001);
assert(abs(rounded_rectangle_finished_wall_thickness(wall) - 7.6) < 0.000001);
assert(rounded_rectangle_perimeter_bay_count(wall) == 29);
assert(abs(
    rounded_rectangle_resolved_perimeter_pitch(wall) *
        rounded_rectangle_perimeter_bay_count(wall) -
        rounded_rectangle_outer_centerline_perimeter(wall)
) < 0.000001);
assert(abs(
    rounded_rectangle_resolved_perimeter_clear_span(wall) -
        8.05810170907873
) < 0.000001);

south = rounded_rectangle_seam_offset(wall);
east = rounded_rectangle_seam_offset(
    rounded_rectangle_wall_spec(
        name = "EAST_SEAM_TEST",
        outside_width = 80,
        outside_depth = 60,
        corner_radius = 12,
        perimeter_clear_span = 8,
        wall_clear_span = 6,
        wall_span_count = 1,
        trace_width = 0.8,
        deposited_layer_height = 0.2,
        deposited_layer_count = 8,
        seam_face = "EAST"
    )
);
north = rounded_rectangle_seam_offset(
    rounded_rectangle_wall_spec(
        name = "NORTH_SEAM_TEST",
        outside_width = 80,
        outside_depth = 60,
        corner_radius = 12,
        perimeter_clear_span = 8,
        wall_clear_span = 6,
        wall_span_count = 1,
        trace_width = 0.8,
        deposited_layer_height = 0.2,
        deposited_layer_count = 8,
        seam_face = "NORTH"
    )
);
assert(south == 0);
assert(east > 0);
assert(abs(north - rounded_rectangle_outer_centerline_perimeter(wall) / 2)
    < 0.000001);

echo("POLYGON STACK ROUNDED RECTANGLE MATH CONTRACT: PASS");

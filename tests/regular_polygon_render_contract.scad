//////////////////////////////////////////////////////////////////////
// LibFile: regular_polygon_render_contract.scad
// Project: Polygon Stack
// FileGroup: Render Contract
// FileSummary: Renders a rounded octagon with three through-wall spans.
//////////////////////////////////////////////////////////////////////

include <../polygon_stack.scad>

wall = rounded_regular_polygon_wall_spec(
    name = "ROUNDED_OCTAGON_RENDER_TEST",
    side_count = 8,
    outside_across_flats = 100,
    corner_radius = 24,
    perimeter_clear_span = 8,
    wall_clear_span = 6,
    wall_span_count = 3,
    trace_width = 0.8,
    deposited_layer_height = 0.4,
    deposited_layer_count = 2,
    seam_face_index = 0,
    first_layer_pattern = "PERIMETER"
);

validate_regular_polygon_wall(wall);
printable_regular_polygon_stack(wall);

echo("POLYGON STACK REGULAR POLYGON RENDER CONTRACT: PASS");

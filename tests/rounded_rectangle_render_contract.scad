//////////////////////////////////////////////////////////////////////
// LibFile: rounded_rectangle_render_contract.scad
// Project: Polygon Stack
// FileGroup: Render Contract
// FileSummary: Renders two direct-contact layers with three wall spans.
//////////////////////////////////////////////////////////////////////

include <../polygon_stack.scad>

wall = rounded_rectangle_wall_spec(
    name = "RENDER_TEST",
    outside_width = 70,
    outside_depth = 60,
    corner_radius = 22,
    perimeter_clear_span = 8,
    wall_clear_span = 5,
    wall_span_count = 3,
    trace_width = 0.8,
    deposited_layer_height = 0.4,
    deposited_layer_count = 2,
    seam_face = "SOUTH",
    first_layer_pattern = "PERIMETER"
);

validate_rounded_rectangle_wall(wall);
printable_rounded_rectangle_stack(wall);

echo("POLYGON STACK ROUNDED RECTANGLE RENDER CONTRACT: PASS");

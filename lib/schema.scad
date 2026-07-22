//////////////////////////////////////////////////////////////////////
// LibFile: schema.scad
// Project: Polygon Stack
// FileGroup: Data Model
// FileSummary: Constructor functions for Polygon Stack records.
//////////////////////////////////////////////////////////////////////

function project_spec(
    name,
    kind,
    status = "stub",
    notes = ""
) = [name, kind, status, notes];

function rounded_rectangle_wall_spec(
    name,
    outside_width,
    outside_depth,
    corner_radius,
    perimeter_clear_span,
    wall_clear_span,
    wall_span_count,
    trace_width,
    deposited_layer_height,
    deposited_layer_count,
    seam_face = "SOUTH",
    first_layer_pattern = "PERIMETER"
) = [
    name,
    outside_width,
    outside_depth,
    corner_radius,
    perimeter_clear_span,
    wall_clear_span,
    wall_span_count,
    trace_width,
    deposited_layer_height,
    deposited_layer_count,
    seam_face,
    first_layer_pattern
];

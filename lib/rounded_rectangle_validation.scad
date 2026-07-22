//////////////////////////////////////////////////////////////////////
// LibFile: rounded_rectangle_validation.scad
// Project: Polygon Stack
// FileGroup: Validation
// FileSummary: Validates the multi-span rounded-rectangle wall contract.
//////////////////////////////////////////////////////////////////////

function polygon_stack_seam_face_valid(face) =
    face == "SOUTH" || face == "EAST" ||
    face == "NORTH" || face == "WEST";

module validate_rounded_rectangle_wall(spec) {
    assert(len(spec) == 12,
        "Rounded rectangle wall records must contain twelve fields.");
    assert(is_string(spec[RR_NAME]) && len(spec[RR_NAME]) > 0,
        "Rounded rectangle wall name must be a non-empty string.");
    assert(spec[RR_OUTSIDE_WIDTH] > 0 && spec[RR_OUTSIDE_DEPTH] > 0,
        "Rounded rectangle outside dimensions must be positive.");
    assert(spec[RR_CORNER_RADIUS] > 0,
        "Rounded rectangle corner radius must be positive.");
    assert(
        spec[RR_CORNER_RADIUS] <=
            min(spec[RR_OUTSIDE_WIDTH], spec[RR_OUTSIDE_DEPTH]) / 2,
        "Corner radius cannot exceed half the smaller outside dimension."
    );
    assert(spec[RR_PERIMETER_CLEAR_SPAN] > 0,
        "Perimeter clear span must be positive.");
    assert(spec[RR_WALL_CLEAR_SPAN] > 0,
        "Through-wall clear span must be positive.");
    assert(
        spec[RR_WALL_SPAN_COUNT] >= 1 &&
            ps_is_integer(spec[RR_WALL_SPAN_COUNT]),
        "Through-wall span count must be a positive integer."
    );
    assert(spec[RR_TRACE_WIDTH] > 0,
        "Trace width must be positive.");
    assert(spec[RR_LAYER_HEIGHT] > 0,
        "Deposited layer height must be positive.");
    assert(
        spec[RR_LAYER_COUNT] >= 1 && ps_is_integer(spec[RR_LAYER_COUNT]),
        "Deposited layer count must be a positive integer."
    );
    assert(polygon_stack_seam_face_valid(spec[RR_SEAM_FACE]),
        str("Unknown seam face: ", spec[RR_SEAM_FACE]));
    assert(polygon_stack_layer_pattern_valid(spec[RR_FIRST_LAYER_PATTERN]),
        str("Unknown first-layer pattern: ", spec[RR_FIRST_LAYER_PATTERN]));
    assert(rounded_rectangle_outer_centerline_radius(spec) > 0,
        "Trace width consumes the outside corner radius.");
    assert(rounded_rectangle_inner_centerline_radius(spec) > 0,
        "Corner radius is too small for the requested wall spans.");
    assert(rounded_rectangle_inner_centerline_width(spec) > 0,
        "Outside width is too small for the requested wall spans.");
    assert(rounded_rectangle_inner_centerline_depth(spec) > 0,
        "Outside depth is too small for the requested wall spans.");
    assert(rounded_rectangle_perimeter_bay_count(spec) >= 4,
        "Rounded rectangle perimeter must contain at least four bays.");
    assert(rounded_rectangle_perimeter_bay_count(spec) % 2 == 0,
        "Rounded rectangle cross-wall alternation requires an even bay count.");

    perimeter_path = rounded_rectangle_perimeter_path(spec);
    cross_wall_path = rounded_rectangle_cross_wall_path(spec);

    assert(!path_has_zero_length_segment(perimeter_path),
        "Perimeter-dominant path contains a zero-length segment.");
    assert(!path_has_zero_length_segment(cross_wall_path),
        "Cross-wall-dominant path contains a zero-length segment.");

    echo("POLYGON STACK ROUNDED RECTANGLE VALIDATION: PASS");
}

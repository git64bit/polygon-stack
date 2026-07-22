//////////////////////////////////////////////////////////////////////
// LibFile: regular_polygon_validation.scad
// Project: Polygon Stack
// FileGroup: Validation
// FileSummary: Validates rounded regular polygons with four through twelve sides.
//////////////////////////////////////////////////////////////////////

module validate_regular_polygon_wall(spec) {
    assert(len(spec) == 12,
        "Regular polygon wall records must contain twelve fields.");
    assert(is_string(spec[RP_NAME]) && len(spec[RP_NAME]) > 0,
        "Regular polygon wall name must be a non-empty string.");
    assert(regular_polygon_side_count_valid(spec[RP_SIDE_COUNT]),
        "Regular polygon side count must be an integer from 4 through 12.");
    assert(spec[RP_OUTSIDE_ACROSS_FLATS] > 0,
        "Outside across-flats size must be positive.");
    assert(spec[RP_CORNER_RADIUS] > 0,
        "Regular polygon corner radius must be positive.");
    assert(spec[RP_PERIMETER_CLEAR_SPAN] > 0,
        "Perimeter clear span must be positive.");
    assert(spec[RP_WALL_CLEAR_SPAN] > 0,
        "Through-wall clear span must be positive.");
    assert(
        spec[RP_WALL_SPAN_COUNT] >= 1 &&
            ps_is_integer(spec[RP_WALL_SPAN_COUNT]),
        "Through-wall span count must be a positive integer."
    );
    assert(spec[RP_TRACE_WIDTH] > 0,
        "Trace width must be positive.");
    assert(spec[RP_LAYER_HEIGHT] > 0,
        "Deposited layer height must be positive.");
    assert(
        spec[RP_LAYER_COUNT] >= 1 &&
            ps_is_integer(spec[RP_LAYER_COUNT]),
        "Deposited layer count must be a positive integer."
    );
    assert(
        ps_is_integer(spec[RP_SEAM_FACE_INDEX]) &&
            spec[RP_SEAM_FACE_INDEX] >= 0 &&
            spec[RP_SEAM_FACE_INDEX] < spec[RP_SIDE_COUNT],
        "Seam face index must identify one existing polygon face."
    );
    assert(polygon_stack_layer_pattern_valid(
        spec[RP_FIRST_LAYER_PATTERN]
    ), str(
        "Unknown first-layer pattern: ",
        spec[RP_FIRST_LAYER_PATTERN]
    ));

    assert(regular_polygon_outer_centerline_apothem(spec) > 0,
        "Trace width consumes the outside across-flats size.");
    assert(regular_polygon_outer_centerline_corner_radius(spec) > 0,
        "Trace width consumes the outside corner radius.");
    assert(
        regular_polygon_outer_centerline_apothem(spec) >
            regular_polygon_outer_centerline_corner_radius(spec),
        "Corner radius leaves no straight seam face."
    );
    assert(regular_polygon_inner_centerline_apothem(spec) > 0,
        "Outside size is too small for the requested wall spans.");
    assert(regular_polygon_inner_centerline_corner_radius(spec) > 0,
        "Corner radius is too small for the requested wall spans.");
    assert(regular_polygon_perimeter_bay_count(spec) >= spec[RP_SIDE_COUNT],
        "Regular polygon perimeter must contain at least one bay per face.");
    assert(regular_polygon_perimeter_bay_count(spec) % 2 == 0,
        "Regular polygon cross-wall alternation requires an even bay count.");

    perimeter_path = regular_polygon_perimeter_path(spec);
    cross_wall_path = regular_polygon_cross_wall_path(spec);

    assert(!path_has_zero_length_segment(perimeter_path),
        "Perimeter-dominant path contains a zero-length segment.");
    assert(!path_has_zero_length_segment(cross_wall_path),
        "Cross-wall-dominant path contains a zero-length segment.");

    echo("POLYGON STACK REGULAR POLYGON VALIDATION: PASS");
}

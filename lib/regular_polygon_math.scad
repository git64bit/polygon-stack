//////////////////////////////////////////////////////////////////////
// LibFile: regular_polygon_math.scad
// Project: Polygon Stack
// FileGroup: Geometry Mathematics
// FileSummary: Resolves rounded regular polygons from an apothem-based nominal outside size.
//////////////////////////////////////////////////////////////////////

function regular_polygon_side_count_valid(side_count) =
    ps_is_integer(side_count) && side_count >= 4 && side_count <= 12;

function regular_polygon_turn_angle(spec) =
    360 / spec[RP_SIDE_COUNT];

function regular_polygon_outer_centerline_apothem(spec) =
    spec[RP_NOMINAL_OUTSIDE_SIZE] / 2 - spec[RP_TRACE_WIDTH] / 2;

function regular_polygon_outer_centerline_corner_radius(spec) =
    spec[RP_CORNER_RADIUS] - spec[RP_TRACE_WIDTH] / 2;

function regular_polygon_wall_pitch(spec) =
    spec[RP_TRACE_WIDTH] + spec[RP_WALL_CLEAR_SPAN];

function regular_polygon_rail_count(spec) =
    spec[RP_WALL_SPAN_COUNT] + 1;

function regular_polygon_finished_wall_thickness(spec) =
    spec[RP_TRACE_WIDTH]
        + spec[RP_WALL_SPAN_COUNT] * regular_polygon_wall_pitch(spec);

function regular_polygon_inner_centerline_offset(spec) =
    spec[RP_WALL_SPAN_COUNT] * regular_polygon_wall_pitch(spec);

function regular_polygon_inner_centerline_apothem(spec) =
    regular_polygon_outer_centerline_apothem(spec)
        - regular_polygon_inner_centerline_offset(spec);

function regular_polygon_inner_centerline_corner_radius(spec) =
    regular_polygon_outer_centerline_corner_radius(spec)
        - regular_polygon_inner_centerline_offset(spec);

function regular_polygon_half_straight_length(
    side_count, apothem, corner_radius
) =
    (apothem - corner_radius) * tan(180 / side_count);

function regular_polygon_outer_centerline_half_straight(spec) =
    regular_polygon_half_straight_length(
        spec[RP_SIDE_COUNT],
        regular_polygon_outer_centerline_apothem(spec),
        regular_polygon_outer_centerline_corner_radius(spec)
    );

function regular_polygon_outer_centerline_straight_length(spec) =
    2 * regular_polygon_outer_centerline_half_straight(spec);

function regular_polygon_outer_centerline_arc_length(spec) =
    2 * PI * regular_polygon_outer_centerline_corner_radius(spec)
        / spec[RP_SIDE_COUNT];

function regular_polygon_outer_centerline_block_length(spec) =
    regular_polygon_outer_centerline_straight_length(spec)
        + regular_polygon_outer_centerline_arc_length(spec);

function regular_polygon_outer_centerline_perimeter(spec) =
    spec[RP_SIDE_COUNT]
        * regular_polygon_outer_centerline_block_length(spec);

function regular_polygon_target_perimeter_pitch(spec) =
    spec[RP_TRACE_WIDTH] + spec[RP_PERIMETER_CLEAR_SPAN];

// The cross-wall path alternates its perimeter advance between the outer and
// inner rails. A closed contour therefore requires an even bay count; an odd
// count would place two neighboring bays in the same phase at the seam.
function _regular_polygon_nearest_even_bay_count(
    target_count, minimum_count
) =
    let(
        rounded_count = max(minimum_count, round(target_count)),
        lower_even = rounded_count % 2 == 0
            ? rounded_count
            : rounded_count - 1,
        upper_even = rounded_count % 2 == 0
            ? rounded_count
            : rounded_count + 1,
        lower_allowed = lower_even >= minimum_count
    )
    rounded_count % 2 == 0
        ? rounded_count
        : !lower_allowed
            ? upper_even
            : target_count - lower_even <= upper_even - target_count
                ? lower_even
                : upper_even;

function regular_polygon_perimeter_bay_count(spec) =
    _regular_polygon_nearest_even_bay_count(
        regular_polygon_outer_centerline_perimeter(spec)
            / regular_polygon_target_perimeter_pitch(spec),
        spec[RP_SIDE_COUNT]
    );

function regular_polygon_resolved_perimeter_pitch(spec) =
    regular_polygon_outer_centerline_perimeter(spec)
        / regular_polygon_perimeter_bay_count(spec);

function regular_polygon_resolved_perimeter_clear_span(spec) =
    regular_polygon_resolved_perimeter_pitch(spec)
        - spec[RP_TRACE_WIDTH];

function regular_polygon_seam_offset(spec) =
    spec[RP_SEAM_FACE_INDEX]
        * regular_polygon_outer_centerline_block_length(spec)
        + regular_polygon_outer_centerline_straight_length(spec) / 2;

function _regular_polygon_wrap_distance(distance, perimeter) =
    distance - floor(distance / perimeter) * perimeter;

function _regular_polygon_unit_vector(angle) =
    [cos(angle), sin(angle)];

// Returns [point, inward_unit_normal] on one rounded regular-polygon contour.
// Face zero is centered on the south flat. Faces increase counterclockwise.
function regular_polygon_frame_at_distance(
    side_count, apothem, corner_radius, distance
) =
    let(
        turn = 360 / side_count,
        half_straight = regular_polygon_half_straight_length(
            side_count, apothem, corner_radius
        ),
        straight = 2 * half_straight,
        arc = 2 * PI * corner_radius / side_count,
        block = straight + arc,
        perimeter = side_count * block,
        s = _regular_polygon_wrap_distance(distance, perimeter),
        face_index = min(side_count - 1, floor(s / block)),
        local = s - face_index * block,
        normal_angle = -90 + face_index * turn,
        outward = _regular_polygon_unit_vector(normal_angle),
        tangent = _regular_polygon_unit_vector(normal_angle + 90),
        face_center = outward * apothem
    )
    local <= straight
        ? [
            face_center + tangent * (-half_straight + local),
            [-outward[0], -outward[1]]
        ]
        : let(
            arc_fraction = (local - straight) / arc,
            arc_angle = normal_angle + arc_fraction * turn,
            arc_outward = _regular_polygon_unit_vector(arc_angle),
            corner_center_angle = normal_angle + turn / 2,
            corner_center_distance =
                (apothem - corner_radius) / cos(turn / 2),
            corner_center =
                _regular_polygon_unit_vector(corner_center_angle)
                    * corner_center_distance
        )
        [
            corner_center + arc_outward * corner_radius,
            [-arc_outward[0], -arc_outward[1]]
        ];

function regular_polygon_rail_offset(spec, rail_index) =
    assert(
        ps_is_integer(rail_index) &&
            rail_index >= 0 &&
            rail_index <= spec[RP_WALL_SPAN_COUNT],
        str("Regular polygon rail index out of range: ", rail_index)
    )
    rail_index * regular_polygon_wall_pitch(spec);

function regular_polygon_wall_point(spec, distance, rail_index = 0) =
    let(
        frame = regular_polygon_frame_at_distance(
            spec[RP_SIDE_COUNT],
            regular_polygon_outer_centerline_apothem(spec),
            regular_polygon_outer_centerline_corner_radius(spec),
            distance
        )
    )
    frame[0] + frame[1] * regular_polygon_rail_offset(spec, rail_index);

function regular_polygon_contour_segment_count(spec) =
    max(
        spec[RP_SIDE_COUNT] * 16,
        4 * regular_polygon_perimeter_bay_count(spec)
    );

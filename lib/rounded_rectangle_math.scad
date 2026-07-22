//////////////////////////////////////////////////////////////////////
// LibFile: rounded_rectangle_math.scad
// Project: Polygon Stack
// FileGroup: Geometry Mathematics
// FileSummary: Resolves multi-span rounded-rectangle wall dimensions and frames.
//////////////////////////////////////////////////////////////////////

function ps_is_integer(value) = floor(value) == value;

function point_distance_2d(a, b) =
    sqrt(pow(b[0] - a[0], 2) + pow(b[1] - a[1], 2));

function path_has_zero_length_segment(points, index = 0) =
    index >= len(points) - 1
        ? false
        : point_distance_2d(points[index], points[index + 1]) < 0.000001
            ? true
            : path_has_zero_length_segment(points, index + 1);

function rounded_rectangle_outer_centerline_width(spec) =
    spec[RR_OUTSIDE_WIDTH] - spec[RR_TRACE_WIDTH];

function rounded_rectangle_outer_centerline_depth(spec) =
    spec[RR_OUTSIDE_DEPTH] - spec[RR_TRACE_WIDTH];

function rounded_rectangle_outer_centerline_radius(spec) =
    spec[RR_CORNER_RADIUS] - spec[RR_TRACE_WIDTH] / 2;

function rounded_rectangle_wall_pitch(spec) =
    spec[RR_TRACE_WIDTH] + spec[RR_WALL_CLEAR_SPAN];

function rounded_rectangle_rail_count(spec) =
    spec[RR_WALL_SPAN_COUNT] + 1;

function rounded_rectangle_finished_wall_thickness(spec) =
    spec[RR_TRACE_WIDTH]
        + spec[RR_WALL_SPAN_COUNT] * rounded_rectangle_wall_pitch(spec);

function rounded_rectangle_inner_centerline_offset(spec) =
    spec[RR_WALL_SPAN_COUNT] * rounded_rectangle_wall_pitch(spec);

function rounded_rectangle_inner_centerline_width(spec) =
    rounded_rectangle_outer_centerline_width(spec)
        - 2 * rounded_rectangle_inner_centerline_offset(spec);

function rounded_rectangle_inner_centerline_depth(spec) =
    rounded_rectangle_outer_centerline_depth(spec)
        - 2 * rounded_rectangle_inner_centerline_offset(spec);

function rounded_rectangle_inner_centerline_radius(spec) =
    rounded_rectangle_outer_centerline_radius(spec)
        - rounded_rectangle_inner_centerline_offset(spec);

function rounded_rectangle_perimeter(width, depth, radius) =
    2 * (width + depth - 4 * radius) + 2 * PI * radius;

function rounded_rectangle_outer_centerline_perimeter(spec) =
    rounded_rectangle_perimeter(
        rounded_rectangle_outer_centerline_width(spec),
        rounded_rectangle_outer_centerline_depth(spec),
        rounded_rectangle_outer_centerline_radius(spec)
    );

// The Customizer clear span is a target. A closed perimeter cannot normally
// contain an integer number of exact target pitches, so the perimeter is
// divided into the nearest whole number of equal bays.
function rounded_rectangle_target_perimeter_pitch(spec) =
    spec[RR_TRACE_WIDTH] + spec[RR_PERIMETER_CLEAR_SPAN];

function rounded_rectangle_perimeter_bay_count(spec) =
    max(
        4,
        round(
            rounded_rectangle_outer_centerline_perimeter(spec)
                / rounded_rectangle_target_perimeter_pitch(spec)
        )
    );

// Retained as a compatibility name for Batch 002 callers.
function rounded_rectangle_regular_bay_count(spec) =
    rounded_rectangle_perimeter_bay_count(spec);

function rounded_rectangle_resolved_perimeter_pitch(spec) =
    rounded_rectangle_outer_centerline_perimeter(spec)
        / rounded_rectangle_perimeter_bay_count(spec);

function rounded_rectangle_resolved_perimeter_clear_span(spec) =
    rounded_rectangle_resolved_perimeter_pitch(spec)
        - spec[RR_TRACE_WIDTH];

// Distance zero is the center of the south face. These offsets locate the
// centers of the other actual straight faces, including non-square rectangles.
function rounded_rectangle_seam_offset(spec) =
    let(
        width = rounded_rectangle_outer_centerline_width(spec),
        depth = rounded_rectangle_outer_centerline_depth(spec),
        radius = rounded_rectangle_outer_centerline_radius(spec),
        half_straight_x = width / 2 - radius,
        straight_y = depth - 2 * radius,
        straight_x = width - 2 * radius,
        quarter_arc = PI * radius / 2,
        east = half_straight_x + quarter_arc + straight_y / 2,
        north = east + straight_y / 2 + quarter_arc + straight_x / 2,
        west = north + straight_x / 2 + quarter_arc + straight_y / 2
    )
    spec[RR_SEAM_FACE] == "SOUTH" ? 0 :
    spec[RR_SEAM_FACE] == "EAST" ? east :
    spec[RR_SEAM_FACE] == "NORTH" ? north :
    spec[RR_SEAM_FACE] == "WEST" ? west :
    0;

function _rounded_rectangle_wrap_distance(distance, perimeter) =
    distance - floor(distance / perimeter) * perimeter;

// Returns [point, inward_unit_normal] on a rounded rectangle centerline.
// Distance zero is the center of the south face and increases CCW.
function rounded_rectangle_frame_at_distance(
    width, depth, radius, distance
) =
    let(
        half_straight_x = width / 2 - radius,
        straight_y = depth - 2 * radius,
        straight_x = width - 2 * radius,
        quarter_arc = PI * radius / 2,
        perimeter = rounded_rectangle_perimeter(width, depth, radius),
        s = _rounded_rectangle_wrap_distance(distance, perimeter),
        c1 = half_straight_x,
        c2 = c1 + quarter_arc,
        c3 = c2 + straight_y,
        c4 = c3 + quarter_arc,
        c5 = c4 + straight_x,
        c6 = c5 + quarter_arc,
        c7 = c6 + straight_y,
        c8 = c7 + quarter_arc
    )
    s <= c1
        ? [[s, -depth / 2], [0, 1]]
    : s <= c2
        ? let(angle = -90 + 90 * (s - c1) / quarter_arc)
          [[
              half_straight_x + radius * cos(angle),
              -straight_y / 2 + radius * sin(angle)
          ], [-cos(angle), -sin(angle)]]
    : s <= c3
        ? [[width / 2, -straight_y / 2 + (s - c2)], [-1, 0]]
    : s <= c4
        ? let(angle = 90 * (s - c3) / quarter_arc)
          [[
              half_straight_x + radius * cos(angle),
              straight_y / 2 + radius * sin(angle)
          ], [-cos(angle), -sin(angle)]]
    : s <= c5
        ? [[half_straight_x - (s - c4), depth / 2], [0, -1]]
    : s <= c6
        ? let(angle = 90 + 90 * (s - c5) / quarter_arc)
          [[
              -half_straight_x + radius * cos(angle),
              straight_y / 2 + radius * sin(angle)
          ], [-cos(angle), -sin(angle)]]
    : s <= c7
        ? [[-width / 2, straight_y / 2 - (s - c6)], [1, 0]]
    : s <= c8
        ? let(angle = 180 + 90 * (s - c7) / quarter_arc)
          [[
              -half_straight_x + radius * cos(angle),
              -straight_y / 2 + radius * sin(angle)
          ], [-cos(angle), -sin(angle)]]
        : [[-half_straight_x + (s - c8), -depth / 2], [0, 1]];

function rounded_rectangle_resolve_rail_index(spec, rail) =
    rail == "outer" ? 0 :
    rail == "inner" ? spec[RR_WALL_SPAN_COUNT] :
    rail;

function rounded_rectangle_rail_offset(spec, rail) =
    let(rail_index = rounded_rectangle_resolve_rail_index(spec, rail))
    assert(
        ps_is_integer(rail_index) && rail_index >= 0 &&
            rail_index <= spec[RR_WALL_SPAN_COUNT],
        str("Rounded rectangle rail index out of range: ", rail_index)
    )
    rail_index * rounded_rectangle_wall_pitch(spec);

function rounded_rectangle_wall_point(spec, distance, rail = 0) =
    let(
        frame = rounded_rectangle_frame_at_distance(
            rounded_rectangle_outer_centerline_width(spec),
            rounded_rectangle_outer_centerline_depth(spec),
            rounded_rectangle_outer_centerline_radius(spec),
            distance
        )
    )
    frame[0] + frame[1] * rounded_rectangle_rail_offset(spec, rail);

function rounded_rectangle_contour_segment_count(spec) =
    max(64, 4 * rounded_rectangle_regular_bay_count(spec));

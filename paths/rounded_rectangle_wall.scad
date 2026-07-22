//////////////////////////////////////////////////////////////////////
// LibFile: rounded_rectangle_wall.scad
// Project: Polygon Stack
// FileGroup: Path Generation
// FileSummary: Generates continuous multi-span rounded-rectangle wall layers.
//////////////////////////////////////////////////////////////////////

function _rounded_rectangle_rail_contour_points(
    spec, rail_index, direction
) =
    let(
        perimeter = rounded_rectangle_outer_centerline_perimeter(spec),
        seam = rounded_rectangle_seam_offset(spec),
        segments = rounded_rectangle_contour_segment_count(spec)
    )
    [
        for (index = [0 : segments])
            rounded_rectangle_wall_point(
                spec,
                seam + direction * index * perimeter / segments,
                rail_index
            )
    ];

function _rounded_rectangle_perimeter_rails(spec, rail_index = 0) =
    rail_index >= rounded_rectangle_rail_count(spec)
        ? []
        : concat(
            _rounded_rectangle_rail_contour_points(
                spec,
                rail_index,
                rail_index % 2 == 0 ? 1 : -1
            ),
            _rounded_rectangle_perimeter_rails(spec, rail_index + 1)
        );

function rounded_rectangle_perimeter_path(spec) =
    _rounded_rectangle_perimeter_rails(spec);

function _rounded_rectangle_rail_advance_points(
    spec, start_distance, end_distance, rail_index
) =
    let(
        contour_step = rounded_rectangle_outer_centerline_perimeter(spec)
            / rounded_rectangle_contour_segment_count(spec),
        subdivisions = max(
            1,
            ceil((end_distance - start_distance) / contour_step)
        )
    )
    [
        for (step = [1 : subdivisions])
            rounded_rectangle_wall_point(
                spec,
                start_distance
                    + step * (end_distance - start_distance) / subdivisions,
                rail_index
            )
    ];

function _rounded_rectangle_cross_points(
    spec, station_distance, from_rail, to_rail
) =
    from_rail < to_rail
        ? [
            for (rail_index = [from_rail + 1 : to_rail])
                rounded_rectangle_wall_point(
                    spec, station_distance, rail_index
                )
        ]
        : [
            for (rail_index = [from_rail - 1 : -1 : to_rail])
                rounded_rectangle_wall_point(
                    spec, station_distance, rail_index
                )
        ];

function _rounded_rectangle_cross_wall_steps(
    spec, index, bay_count, seam, equal_pitch, perimeter
) =
    index >= bay_count
        ? []
        : let(
            inner_rail = spec[RR_WALL_SPAN_COUNT],
            from_rail = index % 2 == 0 ? 0 : inner_rail,
            destination_rail = index % 2 == 0 ? inner_rail : 0,
            station_distance = seam + index * equal_pitch,
            next_distance = index == bay_count - 1
                ? seam + perimeter
                : seam + (index + 1) * equal_pitch,
            cross_points = _rounded_rectangle_cross_points(
                spec,
                station_distance,
                from_rail,
                destination_rail
            ),
            advance_points = _rounded_rectangle_rail_advance_points(
                spec,
                station_distance,
                next_distance,
                destination_rail
            )
        )
        concat(
            cross_points,
            advance_points,
            _rounded_rectangle_cross_wall_steps(
                spec,
                index + 1,
                bay_count,
                seam,
                equal_pitch,
                perimeter
            )
        );

function rounded_rectangle_cross_wall_path(spec) =
    let(
        perimeter = rounded_rectangle_outer_centerline_perimeter(spec),
        seam = rounded_rectangle_seam_offset(spec),
        bay_count = rounded_rectangle_perimeter_bay_count(spec),
        equal_pitch = rounded_rectangle_resolved_perimeter_pitch(spec),
        start = rounded_rectangle_wall_point(spec, seam, 0)
    )
    concat(
        [start],
        _rounded_rectangle_cross_wall_steps(
            spec, 0, bay_count, seam, equal_pitch, perimeter
        )
    );

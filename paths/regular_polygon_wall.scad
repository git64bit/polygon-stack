//////////////////////////////////////////////////////////////////////
// LibFile: regular_polygon_wall.scad
// Project: Polygon Stack
// FileGroup: Path Generation
// FileSummary: Generates continuous multi-span rounded regular-polygon layers.
//////////////////////////////////////////////////////////////////////

function _regular_polygon_rail_contour_points(
    spec, rail_index, direction
) =
    let(
        perimeter = regular_polygon_outer_centerline_perimeter(spec),
        seam = regular_polygon_seam_offset(spec),
        segments = regular_polygon_contour_segment_count(spec)
    )
    [
        for (index = [0 : segments])
            regular_polygon_wall_point(
                spec,
                seam + direction * index * perimeter / segments,
                rail_index
            )
    ];

function _regular_polygon_perimeter_rails(spec, rail_index = 0) =
    rail_index >= regular_polygon_rail_count(spec)
        ? []
        : concat(
            _regular_polygon_rail_contour_points(
                spec,
                rail_index,
                rail_index % 2 == 0 ? 1 : -1
            ),
            _regular_polygon_perimeter_rails(spec, rail_index + 1)
        );

function regular_polygon_perimeter_path(spec) =
    _regular_polygon_perimeter_rails(spec);

function _regular_polygon_rail_advance_points(
    spec, start_distance, end_distance, rail_index
) =
    let(
        contour_step = regular_polygon_outer_centerline_perimeter(spec)
            / regular_polygon_contour_segment_count(spec),
        subdivisions = max(
            1,
            ceil((end_distance - start_distance) / contour_step)
        )
    )
    [
        for (step = [1 : subdivisions])
            regular_polygon_wall_point(
                spec,
                start_distance
                    + step * (end_distance - start_distance) / subdivisions,
                rail_index
            )
    ];

function _regular_polygon_cross_points(
    spec, station_distance, from_rail, to_rail
) =
    from_rail < to_rail
        ? [
            for (rail_index = [from_rail + 1 : to_rail])
                regular_polygon_wall_point(
                    spec, station_distance, rail_index
                )
        ]
        : [
            for (rail_index = [from_rail - 1 : -1 : to_rail])
                regular_polygon_wall_point(
                    spec, station_distance, rail_index
                )
        ];

function _regular_polygon_cross_wall_steps(
    spec, index, bay_count, seam, equal_pitch, perimeter
) =
    index >= bay_count
        ? []
        : let(
            inner_rail = spec[RP_WALL_SPAN_COUNT],
            from_rail = index % 2 == 0 ? 0 : inner_rail,
            destination_rail = index % 2 == 0 ? inner_rail : 0,
            station_distance = seam + index * equal_pitch,
            next_distance = index == bay_count - 1
                ? seam + perimeter
                : seam + (index + 1) * equal_pitch,
            cross_points = _regular_polygon_cross_points(
                spec,
                station_distance,
                from_rail,
                destination_rail
            ),
            advance_points = _regular_polygon_rail_advance_points(
                spec,
                station_distance,
                next_distance,
                destination_rail
            )
        )
        concat(
            cross_points,
            advance_points,
            _regular_polygon_cross_wall_steps(
                spec,
                index + 1,
                bay_count,
                seam,
                equal_pitch,
                perimeter
            )
        );

function regular_polygon_cross_wall_path(spec) =
    let(
        perimeter = regular_polygon_outer_centerline_perimeter(spec),
        seam = regular_polygon_seam_offset(spec),
        bay_count = regular_polygon_perimeter_bay_count(spec),
        equal_pitch = regular_polygon_resolved_perimeter_pitch(spec),
        start = regular_polygon_wall_point(spec, seam, 0)
    )
    concat(
        [start],
        _regular_polygon_cross_wall_steps(
            spec, 0, bay_count, seam, equal_pitch, perimeter
        )
    );

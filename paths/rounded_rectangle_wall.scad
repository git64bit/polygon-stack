//////////////////////////////////////////////////////////////////////
// LibFile: rounded_rectangle_wall.scad
// Project: Polygon Stack
// FileGroup: Path Generation
// FileSummary: Generates continuous one-span rounded-rectangle wall layers.
//////////////////////////////////////////////////////////////////////

function rounded_rectangle_perimeter_path(spec) =
    let(
        perimeter = rounded_rectangle_outer_centerline_perimeter(spec),
        seam = rounded_rectangle_seam_offset(spec),
        segments = rounded_rectangle_contour_segment_count(spec),
        outer_points = [
            for (index = [0 : segments])
                rounded_rectangle_wall_point(
                    spec,
                    seam + index * perimeter / segments,
                    "outer"
                )
        ],
        inner_points = [
            for (index = [0 : segments])
                rounded_rectangle_wall_point(
                    spec,
                    seam - index * perimeter / segments,
                    "inner"
                )
        ]
    )
    concat(outer_points, inner_points);

function _rounded_rectangle_rail_advance_points(
    spec, start_distance, end_distance, rail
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
                rail
            )
    ];

function _rounded_rectangle_cross_wall_steps(
    spec, index, bay_count, seam, equal_pitch, perimeter
) =
    index >= bay_count
        ? []
        : let(
            destination_rail = index % 2 == 0 ? "inner" : "outer",
            station_distance = seam + index * equal_pitch,
            next_distance = index == bay_count - 1
                ? seam + perimeter
                : seam + (index + 1) * equal_pitch,
            cross_point = rounded_rectangle_wall_point(
                spec, station_distance, destination_rail
            ),
            advance_points = _rounded_rectangle_rail_advance_points(
                spec,
                station_distance,
                next_distance,
                destination_rail
            )
        )
        concat(
            [cross_point],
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
        start = rounded_rectangle_wall_point(spec, seam, "outer")
    )
    concat(
        [start],
        _rounded_rectangle_cross_wall_steps(
            spec, 0, bay_count, seam, equal_pitch, perimeter
        )
    );

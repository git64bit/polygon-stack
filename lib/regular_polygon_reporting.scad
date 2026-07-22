//////////////////////////////////////////////////////////////////////
// LibFile: regular_polygon_reporting.scad
// Project: Polygon Stack
// FileGroup: Reporting
// FileSummary: Reports resolved rounded regular-polygon wall geometry.
//////////////////////////////////////////////////////////////////////

module report_regular_polygon_wall(spec, report_level = "full") {
    total_height = spec[RP_LAYER_COUNT] * spec[RP_LAYER_HEIGHT];
    bay_count = regular_polygon_perimeter_bay_count(spec);

    echo("------------------------------------------------------------");
    echo(str("Polygon Stack wall: ", spec[RP_NAME]));
    echo(str("Regular polygon sides: ", spec[RP_SIDE_COUNT]));
    echo(str("Nominal outside size (2 x apothem): ",
        spec[RP_NOMINAL_OUTSIDE_SIZE], " mm"));
    echo(str("Corner radius: ", spec[RP_CORNER_RADIUS], " mm"));
    echo(str("Trace width: ", spec[RP_TRACE_WIDTH], " mm"));
    echo(str("Through-wall clear spans: ", spec[RP_WALL_SPAN_COUNT]));
    echo(str("Through-wall rails: ", regular_polygon_rail_count(spec)));
    echo(str("Through-wall clear span: ",
        spec[RP_WALL_CLEAR_SPAN], " mm"));
    echo(str("Finished wall thickness: ",
        regular_polygon_finished_wall_thickness(spec), " mm"));
    echo(str("Equal perimeter bays: ", bay_count));
    echo(str("Requested perimeter clear span: ",
        spec[RP_PERIMETER_CLEAR_SPAN], " mm"));
    echo(str("Resolved equal perimeter clear span: ",
        regular_polygon_resolved_perimeter_clear_span(spec), " mm"));
    echo(str("Seam face index: ", spec[RP_SEAM_FACE_INDEX]));
    echo(str("Deposited layer height: ",
        spec[RP_LAYER_HEIGHT], " mm"));
    echo(str("Deposited layer count: ", spec[RP_LAYER_COUNT]));
    echo(str("Total stack height: ", total_height, " mm"));
    echo(str("First-layer pattern: ", spec[RP_FIRST_LAYER_PATTERN]));

    if (report_level == "full")
        for (layer_index = [0 : spec[RP_LAYER_COUNT] - 1])
            echo(str(
                "Layer ", layer_index + 1,
                ": pattern=",
                regular_polygon_layer_pattern(
                    layer_index, spec[RP_FIRST_LAYER_PATTERN]
                ),
                ", Z=", layer_index * spec[RP_LAYER_HEIGHT], " mm"
            ));

    echo("Every layer is one continuous path and rests directly on the prior layer.");
    echo("------------------------------------------------------------");
}

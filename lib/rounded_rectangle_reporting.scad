//////////////////////////////////////////////////////////////////////
// LibFile: rounded_rectangle_reporting.scad
// Project: Polygon Stack
// FileGroup: Reporting
// FileSummary: Reports resolved multi-span rounded-rectangle wall geometry.
//////////////////////////////////////////////////////////////////////

module report_rounded_rectangle_wall(spec, report_level = "full") {
    total_height = spec[RR_LAYER_COUNT] * spec[RR_LAYER_HEIGHT];
    bay_count = rounded_rectangle_perimeter_bay_count(spec);

    echo("------------------------------------------------------------");
    echo(str("Polygon Stack wall: ", spec[RR_NAME]));
    echo(str("Outside size: ", spec[RR_OUTSIDE_WIDTH], " x ",
        spec[RR_OUTSIDE_DEPTH], " mm"));
    echo(str("Corner radius: ", spec[RR_CORNER_RADIUS], " mm"));
    echo(str("Trace width: ", spec[RR_TRACE_WIDTH], " mm"));
    echo(str("Through-wall clear spans: ", spec[RR_WALL_SPAN_COUNT]));
    echo(str("Through-wall rails: ", rounded_rectangle_rail_count(spec)));
    echo(str("Through-wall clear span: ",
        spec[RR_WALL_CLEAR_SPAN], " mm"));
    echo(str("Finished wall thickness: ",
        rounded_rectangle_finished_wall_thickness(spec), " mm"));
    echo(str("Equal perimeter bays: ", bay_count));
    echo(str("Requested perimeter clear span: ",
        spec[RR_PERIMETER_CLEAR_SPAN], " mm"));
    echo(str("Resolved equal perimeter clear span: ",
        rounded_rectangle_resolved_perimeter_clear_span(spec), " mm"));
    echo(str("Seam face: ", spec[RR_SEAM_FACE]));
    echo(str("Deposited layer height: ",
        spec[RR_LAYER_HEIGHT], " mm"));
    echo(str("Deposited layer count: ", spec[RR_LAYER_COUNT]));
    echo(str("Total stack height: ", total_height, " mm"));
    echo(str("First-layer pattern: ", spec[RR_FIRST_LAYER_PATTERN]));

    if (report_level == "full")
        for (layer_index = [0 : spec[RR_LAYER_COUNT] - 1])
            echo(str(
                "Layer ", layer_index + 1,
                ": pattern=",
                rounded_rectangle_layer_pattern(
                    layer_index, spec[RR_FIRST_LAYER_PATTERN]
                ),
                ", Z=", layer_index * spec[RR_LAYER_HEIGHT], " mm"
            ));

    echo("Every layer is one continuous path and rests directly on the prior layer.");
    echo("------------------------------------------------------------");
}

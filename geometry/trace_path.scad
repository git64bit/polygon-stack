//////////////////////////////////////////////////////////////////////
// LibFile: trace_path.scad
// Project: Polygon Stack
// FileGroup: Printable Geometry
// FileSummary: Sweeps a rounded deposited trace along an arbitrary XY polyline.
//////////////////////////////////////////////////////////////////////

module _polygon_stack_trace_segment_2d(a, b, width) {
    assert(point_distance_2d(a, b) > 0.000001,
        "Deposited trace segments must have nonzero length.");

    hull() {
        translate(a) circle(d = width, $fn = 16);
        translate(b) circle(d = width, $fn = 16);
    }
}

module rounded_trace_path_2d(points, width) {
    assert(len(points) >= 2,
        "A deposited Polygon Stack path requires at least two points.");
    assert(width > 0,
        "Deposited trace width must be positive.");

    union()
        for (index = [0 : len(points) - 2])
            _polygon_stack_trace_segment_2d(
                points[index], points[index + 1], width
            );
}

module printable_rounded_trace_layer(points, width, height) {
    assert(height > 0,
        "Deposited layer height must be positive.");

    linear_extrude(height = height, convexity = 12)
        rounded_trace_path_2d(points, width);
}

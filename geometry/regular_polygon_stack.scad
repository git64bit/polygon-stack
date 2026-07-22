//////////////////////////////////////////////////////////////////////
// LibFile: regular_polygon_stack.scad
// Project: Polygon Stack
// FileGroup: Printable Geometry
// FileSummary: Alternates rounded regular-polygon wall paths by deposited layer.
//////////////////////////////////////////////////////////////////////

function regular_polygon_layer_pattern(
    layer_index, first_layer_pattern = "PERIMETER"
) =
    assert(layer_index >= 0 && ps_is_integer(layer_index),
        "Polygon Stack layer index must be a nonnegative integer.")
    assert(polygon_stack_layer_pattern_valid(first_layer_pattern),
        "First-layer pattern must be PERIMETER or CROSS_WALL.")
    layer_index % 2 == 0
        ? first_layer_pattern
        : (first_layer_pattern == "PERIMETER"
            ? "CROSS_WALL" : "PERIMETER");

module printable_regular_polygon_stack(spec) {
    for (layer_index = [0 : spec[RP_LAYER_COUNT] - 1]) {
        pattern = regular_polygon_layer_pattern(
            layer_index,
            spec[RP_FIRST_LAYER_PATTERN]
        );
        points = pattern == "PERIMETER"
            ? regular_polygon_perimeter_path(spec)
            : regular_polygon_cross_wall_path(spec);

        translate([0, 0, layer_index * spec[RP_LAYER_HEIGHT]])
            printable_rounded_trace_layer(
                points,
                spec[RP_TRACE_WIDTH],
                spec[RP_LAYER_HEIGHT]
            );
    }
}

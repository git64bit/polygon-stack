//////////////////////////////////////////////////////////////////////
// LibFile: rounded_rectangle_stack.scad
// Project: Polygon Stack
// FileGroup: Printable Geometry
// FileSummary: Alternates multi-rail perimeter and cross-wall deposited layers.
//////////////////////////////////////////////////////////////////////

function rounded_rectangle_layer_pattern(
    layer_index, first_layer_pattern = "PERIMETER"
) =
    assert(layer_index >= 0 && ps_is_integer(layer_index),
        "Polygon Stack layer index must be a nonnegative integer.")
    assert(
        first_layer_pattern == "PERIMETER" ||
        first_layer_pattern == "CROSS_WALL",
        "First-layer pattern must be PERIMETER or CROSS_WALL."
    )
    layer_index % 2 == 0
        ? first_layer_pattern
        : (first_layer_pattern == "PERIMETER"
            ? "CROSS_WALL" : "PERIMETER");

module printable_rounded_rectangle_stack(spec) {
    for (layer_index = [0 : spec[RR_LAYER_COUNT] - 1]) {
        pattern = rounded_rectangle_layer_pattern(
            layer_index,
            spec[RR_FIRST_LAYER_PATTERN]
        );
        points = pattern == "PERIMETER"
            ? rounded_rectangle_perimeter_path(spec)
            : rounded_rectangle_cross_wall_path(spec);

        translate([0, 0, layer_index * spec[RR_LAYER_HEIGHT]])
            printable_rounded_trace_layer(
                points,
                spec[RR_TRACE_WIDTH],
                spec[RR_LAYER_HEIGHT]
            );
    }
}

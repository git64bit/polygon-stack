//////////////////////////////////////////////////////////////////////
// LibFile: defaults.scad
// Project: Polygon Stack
// FileGroup: Workbench Configuration
// FileSummary: Resolves wrapper inputs into stable internal values.
//////////////////////////////////////////////////////////////////////

wb_workbench_name = is_undef(workbench_name)
    ? "development" : workbench_name;
wb_project_name = is_undef(project_name_selected)
    ? "ROUNDED_POLYGON_LAB" : project_name_selected;
wb_render_mode = is_undef(render_mode)
    ? "report_only" : render_mode;
wb_report_level = is_undef(report_level)
    ? "full" : report_level;

wb_lab_outside_width = is_undef(lab_outside_width)
    ? 80 : lab_outside_width;
wb_lab_outside_depth = is_undef(lab_outside_depth)
    ? 60 : lab_outside_depth;
wb_lab_corner_radius = is_undef(lab_corner_radius)
    ? 20 : lab_corner_radius;
wb_lab_perimeter_clear_span = is_undef(lab_perimeter_clear_span)
    ? 8 : lab_perimeter_clear_span;
wb_lab_wall_clear_span = is_undef(lab_wall_clear_span)
    ? 6 : lab_wall_clear_span;
wb_lab_wall_span_count = is_undef(lab_wall_span_count)
    ? 1 : lab_wall_span_count;
wb_lab_trace_width = is_undef(lab_trace_width)
    ? 0.8 : lab_trace_width;
wb_lab_deposited_layer_height = is_undef(lab_deposited_layer_height)
    ? 0.2 : lab_deposited_layer_height;
wb_lab_deposited_layer_count = is_undef(lab_deposited_layer_count)
    ? 8 : lab_deposited_layer_count;
wb_lab_seam_face = is_undef(lab_seam_face)
    ? "SOUTH" : lab_seam_face;
wb_lab_first_layer_pattern = is_undef(lab_first_layer_pattern)
    ? "PERIMETER" : lab_first_layer_pattern;

wb_lab_polygon_side_count = is_undef(lab_polygon_side_count)
    ? 8 : lab_polygon_side_count;
wb_lab_polygon_nominal_outside_size =
    !is_undef(lab_polygon_nominal_outside_size)
        ? lab_polygon_nominal_outside_size
        : !is_undef(lab_polygon_outside_across_flats)
            ? lab_polygon_outside_across_flats
            : 80;
wb_lab_polygon_seam_face_index =
    is_undef(lab_polygon_seam_face_index)
        ? 0 : lab_polygon_seam_face_index;

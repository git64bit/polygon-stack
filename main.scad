//////////////////////////////////////////////////////////////////////
// LibFile: main.scad
// Project: Polygon Stack
// FileGroup: Shared Workbench Orchestrator
// FileSummary: Routes executable wrappers through the independent framework.
//////////////////////////////////////////////////////////////////////

include <polygon_stack.scad>
include <config/defaults.scad>
include <config/workbenches.scad>
include <registries/laboratory_projects.scad>
include <registries/catalog_projects.scad>
include <config/projects.scad>

module run_polygon_stack_project() {
    validate_workbench_selection(
        wb_workbench_name,
        wb_project_name,
        PROJECTS,
        wb_render_mode
    );

    project = named_record(PROJECTS, wb_project_name, "project");
    validate_project(project);
    report_project(project, wb_report_level);

    if (project[PR_KIND] == "rounded_polygon") {
        wall = rounded_rectangle_wall_spec(
            name = wb_project_name,
            outside_width = wb_lab_outside_width,
            outside_depth = wb_lab_outside_depth,
            corner_radius = wb_lab_corner_radius,
            perimeter_clear_span = wb_lab_perimeter_clear_span,
            wall_clear_span = wb_lab_wall_clear_span,
            wall_span_count = wb_lab_wall_span_count,
            trace_width = wb_lab_trace_width,
            deposited_layer_height = wb_lab_deposited_layer_height,
            deposited_layer_count = wb_lab_deposited_layer_count,
            seam_face = wb_lab_seam_face,
            first_layer_pattern = wb_lab_first_layer_pattern
        );

        validate_rounded_rectangle_wall(wall);
        report_rounded_rectangle_wall(wall, wb_report_level);

        if (wb_render_mode == "structural_wall")
            printable_rounded_rectangle_stack(wall);
    }
    else if (project[PR_KIND] == "rounded_regular_polygon") {
        wall = rounded_regular_polygon_wall_spec(
            name = wb_project_name,
            side_count = wb_lab_polygon_side_count,
            nominal_outside_size =
                wb_lab_polygon_nominal_outside_size,
            corner_radius = wb_lab_corner_radius,
            perimeter_clear_span = wb_lab_perimeter_clear_span,
            wall_clear_span = wb_lab_wall_clear_span,
            wall_span_count = wb_lab_wall_span_count,
            trace_width = wb_lab_trace_width,
            deposited_layer_height = wb_lab_deposited_layer_height,
            deposited_layer_count = wb_lab_deposited_layer_count,
            seam_face_index = wb_lab_polygon_seam_face_index,
            first_layer_pattern = wb_lab_first_layer_pattern
        );

        validate_regular_polygon_wall(wall);
        report_regular_polygon_wall(wall, wb_report_level);

        if (wb_render_mode == "structural_wall")
            printable_regular_polygon_stack(wall);
    }
    else
        echo("Polygon Stack Catalog contains no released geometry.");

    echo("POLYGON STACK PROJECT VALIDATION: PASS");
}

run_polygon_stack_project();

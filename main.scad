//////////////////////////////////////////////////////////////////////
// LibFile: main.scad
// Project: Polygon Stack
// FileGroup: Shared Workbench Orchestrator
// FileSummary: Routes executable wrappers through the independent scaffold.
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

    echo("POLYGON STACK PROJECT VALIDATION: PASS");
}

run_polygon_stack_project();

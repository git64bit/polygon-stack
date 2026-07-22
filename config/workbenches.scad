//////////////////////////////////////////////////////////////////////
// LibFile: workbenches.scad
// Project: Polygon Stack
// FileGroup: Workbench Routing
// FileSummary: Defines independent Laboratory and Catalog workbenches.
//////////////////////////////////////////////////////////////////////

WORKBENCH_NAMES = ["development", "laboratory", "catalog"];

function workbench_name_valid(name) =
    len([for (candidate = WORKBENCH_NAMES)
        if (candidate == name) candidate]) == 1;

function workbench_render_mode_allowed(name, mode) =
    workbench_name_valid(name) &&
    (
        mode == "report_only" ||
        ((name == "development" || name == "laboratory") &&
            mode == "structural_wall")
    );

module validate_workbench_selection(
    workbench_name,
    project_name,
    project_registry,
    render_mode
) {
    assert(workbench_name_valid(workbench_name),
        str("Unknown Polygon Stack workbench: ", workbench_name));
    assert(len(records_named(project_registry, project_name)) == 1,
        str("Project '", project_name,
            "' is not registered in workbench '", workbench_name, "'."));
    assert(workbench_render_mode_allowed(workbench_name, render_mode),
        str("Render mode '", render_mode,
            "' is not allowed in workbench '", workbench_name, "'."));

    echo(str("POLYGON STACK WORKBENCH: ", workbench_name));
    echo("POLYGON STACK WORKBENCH VALIDATION: PASS");
}

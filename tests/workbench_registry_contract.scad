//////////////////////////////////////////////////////////////////////
// LibFile: workbench_registry_contract.scad
// Project: Polygon Stack
// FileGroup: Contract Test
// FileSummary: Verifies Laboratory and Catalog registry isolation.
//////////////////////////////////////////////////////////////////////

include <../polygon_stack.scad>
include <../config/defaults.scad>
include <../config/workbenches.scad>
include <../registries/laboratory_projects.scad>
include <../registries/catalog_projects.scad>

assert(len(LABORATORY_PROJECTS) == 2);
assert(LABORATORY_PROJECTS[0][PR_NAME] == "ROUNDED_POLYGON_LAB");
assert(LABORATORY_PROJECTS[0][PR_STATUS] == "laboratory");
assert(LABORATORY_PROJECTS[1][PR_NAME] ==
    "ROUNDED_REGULAR_POLYGON_LAB");
assert(LABORATORY_PROJECTS[1][PR_KIND] ==
    "rounded_regular_polygon");
assert(LABORATORY_PROJECTS[1][PR_STATUS] == "laboratory");
assert(len(CATALOG_PROJECTS) == 1);
assert(CATALOG_PROJECTS[0][PR_NAME] == "CATALOG_WORKBENCH_STUB");

assert(len(records_named(
    LABORATORY_PROJECTS,
    "CATALOG_WORKBENCH_STUB"
)) == 0);
assert(len(records_named(
    CATALOG_PROJECTS,
    "ROUNDED_POLYGON_LAB"
)) == 0);
assert(len(records_named(
    CATALOG_PROJECTS,
    "ROUNDED_REGULAR_POLYGON_LAB"
)) == 0);

assert(workbench_render_mode_allowed("laboratory", "report_only"));
assert(workbench_render_mode_allowed("laboratory", "structural_wall"));
assert(workbench_render_mode_allowed("catalog", "report_only"));
assert(!workbench_render_mode_allowed("catalog", "structural_wall"));
assert(POLYGON_STACK_SCAFFOLD_VERSION == 4);

echo("POLYGON STACK WORKBENCH REGISTRY CONTRACT: PASS");

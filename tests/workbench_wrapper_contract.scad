//////////////////////////////////////////////////////////////////////
// LibFile: workbench_wrapper_contract.scad
// Project: Polygon Stack
// FileGroup: Contract Test
// FileSummary: Verifies fallback values before geometry parameters exist.
//////////////////////////////////////////////////////////////////////

include <../config/defaults.scad>

assert(wb_workbench_name == "development");
assert(wb_project_name == "ROUNDED_POLYGON_LAB");
assert(wb_render_mode == "report_only");
assert(wb_report_level == "full");

echo("POLYGON STACK WORKBENCH WRAPPER CONTRACT: PASS");

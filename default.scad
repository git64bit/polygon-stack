//////////////////////////////////////////////////////////////////////
// LibFile: default.scad
// Project: Polygon Stack
// FileGroup: Development Workbench Entry Point
// FileSummary: Broad maintainer wrapper for architecture validation.
//////////////////////////////////////////////////////////////////////

/* [Project selection] */
project_name_selected = "ROUNDED_POLYGON_LAB"; // [ROUNDED_POLYGON_LAB,ROUNDED_REGULAR_POLYGON_LAB,CATALOG_WORKBENCH_STUB]

/* [Render mode] */
render_mode = "report_only"; // [report_only]

/* [Console report] */
report_level = "full"; // [summary,full]

/* [Hidden] */
workbench_name = "development";
include <main.scad>

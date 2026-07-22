//////////////////////////////////////////////////////////////////////
// LibFile: polygon_stack.scad
// Project: Polygon Stack
// FileGroup: Public Foundation
// FileSummary: Loads the independent Polygon Stack data and geometry contract.
//////////////////////////////////////////////////////////////////////

POLYGON_STACK_API_VERSION = 1;
POLYGON_STACK_SCHEMA_VERSION = 5;
POLYGON_STACK_SCAFFOLD_VERSION = 5;
POLYGON_STACK_ROUNDED_RECTANGLE_CONTRACT_VERSION = 3;
POLYGON_STACK_REGULAR_POLYGON_CONTRACT_VERSION = 2;

include <lib/indices.scad>
include <lib/schema.scad>
include <lib/lookup.scad>
include <lib/validation.scad>
include <lib/reporting.scad>
include <lib/closed_contour_math.scad>

include <lib/rounded_rectangle_math.scad>
include <paths/rounded_rectangle_wall.scad>
include <geometry/trace_path.scad>
include <geometry/rounded_rectangle_stack.scad>
include <lib/rounded_rectangle_validation.scad>
include <lib/rounded_rectangle_reporting.scad>

include <lib/regular_polygon_math.scad>
include <paths/regular_polygon_wall.scad>
include <geometry/regular_polygon_stack.scad>
include <lib/regular_polygon_validation.scad>
include <lib/regular_polygon_reporting.scad>

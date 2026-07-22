//////////////////////////////////////////////////////////////////////
// LibFile: regular_polygon_legacy_preset_contract.scad
// Project: Polygon Stack
// FileGroup: Contract Test
// FileSummary: Verifies Batch 004 across-flats presets resolve to nominal size.
//////////////////////////////////////////////////////////////////////

lab_polygon_outside_across_flats = 92;
include <../config/defaults.scad>

assert(wb_lab_polygon_nominal_outside_size == 92);

echo("POLYGON STACK REGULAR POLYGON LEGACY PRESET CONTRACT: PASS");

//////////////////////////////////////////////////////////////////////
// LibFile: public_foundation_contract.scad
// Project: Polygon Stack
// FileGroup: Contract Test
// FileSummary: Verifies the independent data/lookup foundation.
//////////////////////////////////////////////////////////////////////

include <../polygon_stack.scad>

TEST_PROJECTS = [
    project_spec(
        name = "TEST_POLYGON",
        kind = "rounded_polygon",
        status = "laboratory",
        notes = "Rounded rectangle contract fixture."
    ),
    project_spec(
        name = "TEST_REGULAR_POLYGON",
        kind = "rounded_regular_polygon",
        status = "laboratory",
        notes = "Rounded regular-polygon contract fixture."
    )
];

project = named_record(TEST_PROJECTS, "TEST_POLYGON", "test project");
regular_project = named_record(
    TEST_PROJECTS, "TEST_REGULAR_POLYGON", "test project"
);
validate_project(project);
validate_project(regular_project);

wall = rounded_rectangle_wall_spec(
    name = "TEST_WALL",
    outside_width = 80,
    outside_depth = 60,
    corner_radius = 12,
    perimeter_clear_span = 8,
    wall_clear_span = 6,
    wall_span_count = 1,
    trace_width = 0.8,
    deposited_layer_height = 0.2,
    deposited_layer_count = 8
);

regular_wall = rounded_regular_polygon_wall_spec(
    name = "TEST_REGULAR_WALL",
    side_count = 8,
    outside_across_flats = 80,
    corner_radius = 20,
    perimeter_clear_span = 8,
    wall_clear_span = 6,
    wall_span_count = 1,
    trace_width = 0.8,
    deposited_layer_height = 0.2,
    deposited_layer_count = 8
);

assert(project[PR_KIND] == "rounded_polygon");
assert(regular_project[PR_KIND] == "rounded_regular_polygon");
assert(len(wall) == 12);
assert(len(regular_wall) == 12);
assert(POLYGON_STACK_API_VERSION == 1);
assert(POLYGON_STACK_SCHEMA_VERSION == 4);
assert(POLYGON_STACK_ROUNDED_RECTANGLE_CONTRACT_VERSION == 2);
assert(POLYGON_STACK_REGULAR_POLYGON_CONTRACT_VERSION == 1);

echo("POLYGON STACK PUBLIC FOUNDATION CONTRACT: PASS");

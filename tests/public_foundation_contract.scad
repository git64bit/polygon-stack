//////////////////////////////////////////////////////////////////////
// LibFile: public_foundation_contract.scad
// Project: Polygon Stack
// FileGroup: Contract Test
// FileSummary: Verifies the copied independent data/lookup foundation.
//////////////////////////////////////////////////////////////////////

include <../polygon_stack.scad>

TEST_PROJECTS = [
    project_spec(
        name = "TEST_POLYGON",
        kind = "rounded_polygon",
        status = "laboratory",
        notes = "Contract fixture."
    )
];

project = named_record(TEST_PROJECTS, "TEST_POLYGON", "test project");
validate_project(project);

assert(project[PR_KIND] == "rounded_polygon");
assert(POLYGON_STACK_API_VERSION == 1);
assert(POLYGON_STACK_SCHEMA_VERSION == 1);

echo("POLYGON STACK PUBLIC FOUNDATION CONTRACT: PASS");

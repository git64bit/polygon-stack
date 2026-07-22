//////////////////////////////////////////////////////////////////////
// LibFile: validation.scad
// Project: Polygon Stack
// FileGroup: Validation
// FileSummary: Validates shared project and layer-pattern contracts.
//////////////////////////////////////////////////////////////////////

function polygon_project_kind_valid(kind) =
    kind == "rounded_polygon" ||
    kind == "rounded_regular_polygon" ||
    kind == "catalog";

function polygon_project_status_valid(status) =
    status == "stub" ||
    status == "laboratory" ||
    status == "released" ||
    status == "retired";

function polygon_stack_layer_pattern_valid(pattern) =
    pattern == "PERIMETER" || pattern == "CROSS_WALL";

module validate_project(project) {
    assert(len(project) == 4,
        "Polygon Stack project records must contain four fields.");
    assert(is_string(project[PR_NAME]) && len(project[PR_NAME]) > 0,
        "Polygon Stack project name must be a non-empty string.");
    assert(polygon_project_kind_valid(project[PR_KIND]),
        str("Unknown Polygon Stack project kind: ", project[PR_KIND]));
    assert(polygon_project_status_valid(project[PR_STATUS]),
        str("Unknown Polygon Stack project status: ", project[PR_STATUS]));
}

//////////////////////////////////////////////////////////////////////
// LibFile: laboratory_projects.scad
// Project: Polygon Stack
// FileGroup: Laboratory Registry
// FileSummary: Registers mutable Polygon Stack development projects.
//////////////////////////////////////////////////////////////////////

LABORATORY_PROJECTS = [
    project_spec(
        name = "ROUNDED_POLYGON_LAB",
        kind = "rounded_polygon",
        status = "laboratory",
        notes = str(
            "Mutable multi-span rounded-rectangle wall. Layers alternate ",
            "perimeter-dominant and cross-wall-dominant continuous paths."
        )
    ),
    project_spec(
        name = "ROUNDED_REGULAR_POLYGON_LAB",
        kind = "rounded_regular_polygon",
        status = "laboratory",
        notes = str(
            "Mutable rounded regular polygon with four through twelve sides, ",
            "sized by twice the outside apothem."
        )
    )
];

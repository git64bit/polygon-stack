//////////////////////////////////////////////////////////////////////
// LibFile: schema.scad
// Project: Polygon Stack
// FileGroup: Data Model
// FileSummary: Constructor functions for Polygon Stack records.
//////////////////////////////////////////////////////////////////////

function project_spec(
    name,
    kind,
    status = "stub",
    notes = ""
) = [name, kind, status, notes];

//////////////////////////////////////////////////////////////////////
// LibFile: reporting.scad
// Project: Polygon Stack
// FileGroup: Reporting
// FileSummary: Reports the selected project without creating geometry.
//////////////////////////////////////////////////////////////////////

module report_project(project, report_level = "full") {
    echo("--- Polygon Stack project ---");
    echo(str("Name: ", project[PR_NAME]));
    echo(str("Kind: ", project[PR_KIND]));
    echo(str("Status: ", project[PR_STATUS]));

    if (report_level == "full")
        echo(str("Notes: ", project[PR_NOTES]));
}

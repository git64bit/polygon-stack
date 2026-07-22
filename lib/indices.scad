//////////////////////////////////////////////////////////////////////
// LibFile: indices.scad
// Project: Polygon Stack
// FileGroup: Data Model
// FileSummary: Named indexes for Polygon Stack record vectors.
//////////////////////////////////////////////////////////////////////

// Project specification
PR_NAME = 0;
PR_KIND = 1;
PR_STATUS = 2;
PR_NOTES = 3;

// Rounded rectangle wall specification
RR_NAME = 0;
RR_OUTSIDE_WIDTH = 1;
RR_OUTSIDE_DEPTH = 2;
RR_CORNER_RADIUS = 3;
RR_PERIMETER_CLEAR_SPAN = 4;
RR_WALL_CLEAR_SPAN = 5;
RR_WALL_SPAN_COUNT = 6;
RR_TRACE_WIDTH = 7;
RR_LAYER_HEIGHT = 8;
RR_LAYER_COUNT = 9;
RR_SEAM_FACE = 10;
RR_FIRST_LAYER_PATTERN = 11;

// Rounded regular-polygon wall specification
RP_NAME = 0;
RP_SIDE_COUNT = 1;
RP_OUTSIDE_ACROSS_FLATS = 2;
RP_CORNER_RADIUS = 3;
RP_PERIMETER_CLEAR_SPAN = 4;
RP_WALL_CLEAR_SPAN = 5;
RP_WALL_SPAN_COUNT = 6;
RP_TRACE_WIDTH = 7;
RP_LAYER_HEIGHT = 8;
RP_LAYER_COUNT = 9;
RP_SEAM_FACE_INDEX = 10;
RP_FIRST_LAYER_PATTERN = 11;

//////////////////////////////////////////////////////////////////////
// LibFile: closed_contour_math.scad
// Project: Polygon Stack
// FileGroup: Geometry Mathematics
// FileSummary: Shared bay-count rules for closed alternating contours.
//////////////////////////////////////////////////////////////////////

// A cross-wall path alternates its perimeter advance between outer and inner
// rails. A closed contour therefore requires an even bay count; an odd count
// would place the two bays meeting at the seam in the same phase.
function closed_contour_nearest_even_bay_count(
    target_count, minimum_count
) =
    let(
        rounded_count = max(minimum_count, round(target_count)),
        lower_even = rounded_count % 2 == 0
            ? rounded_count
            : rounded_count - 1,
        upper_even = rounded_count % 2 == 0
            ? rounded_count
            : rounded_count + 1,
        lower_allowed = lower_even >= minimum_count
    )
    rounded_count % 2 == 0
        ? rounded_count
        : !lower_allowed
            ? upper_even
            : target_count - lower_even <= upper_even - target_count
                ? lower_even
                : upper_even;

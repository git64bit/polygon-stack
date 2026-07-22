//////////////////////////////////////////////////////////////////////
// LibFile: closed_contour_math_contract.scad
// Project: Polygon Stack
// FileGroup: Contract Test
// FileSummary: Verifies shared even-bay resolution for closed contours.
//////////////////////////////////////////////////////////////////////

include <../polygon_stack.scad>

assert(closed_contour_nearest_even_bay_count(29.19, 4) == 30);
assert(closed_contour_nearest_even_bay_count(28.20, 4) == 28);
assert(closed_contour_nearest_even_bay_count(28.50, 4) == 28);
assert(closed_contour_nearest_even_bay_count(5.00, 5) == 6);
assert(closed_contour_nearest_even_bay_count(3.00, 4) == 4);

for (target = [4 : 0.25 : 40])
    assert(closed_contour_nearest_even_bay_count(target, 4) % 2 == 0);

echo("POLYGON STACK CLOSED CONTOUR MATH CONTRACT: PASS");

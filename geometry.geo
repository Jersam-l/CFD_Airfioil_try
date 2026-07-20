// Scramjet 2D mesh extruded for OpenFOAM
lc_far = 8.0;
lc_wall = 2.0;
lc_strut = 1.0;

// Outer duct
Point(1)  = {0,    0,      0, lc_wall};
Point(2)  = {37,   0,      0, lc_wall};
Point(3)  = {69,   0,      0, lc_wall};
Point(4)  = {300,  0,      0, lc_far};
Point(5)  = {300,  67.578, 0, lc_far};
Point(6)  = {69,   55.472, 0, lc_wall};
Point(7)  = {37,   55.0,   0, lc_wall};
Point(8)  = {0,    55.0,   0, lc_wall};

// Strut
Point(10) = {37,   29.5,   0, lc_strut};
Point(11) = {60,   31.5,   0, lc_strut};
Point(12) = {69,   35.5,   0, lc_strut};
Point(13) = {69,   19.5,   0, lc_strut};
Point(14) = {60,   23.5,   0, lc_strut};
Point(15) = {37,   25.5,   0, lc_strut};

// Outer boundary lines
Line(1) = {1, 2};
Line(2) = {2, 3};
Line(3) = {3, 4};
Line(4) = {4, 5};
Line(5) = {5, 6};
Line(6) = {6, 7};
Line(7) = {7, 8};
Line(8) = {8, 1};

// Strut lines
Line(10) = {10, 11};
Line(11) = {11, 12};
Line(12) = {12, 13};
Line(13) = {13, 14};
Line(14) = {14, 15};
Line(15) = {15, 10};

// Surface
Curve Loop(1) = {1, 2, 3, 4, 5, 6, 7, 8};
Curve Loop(2) = {10, 11, 12, 13, 14, 15};
Plane Surface(1) = {1, -2};

// Extrude one layer in Z (thickness = 1 unit)
ext[] = Extrude {0, 0, 1} {
  Surface{1};
  Layers{1};
  Recombine;
};

// Physical groups - use extruded surfaces
Physical Volume("fluid")      = {ext[1]};
Physical Surface("inlet")     = {ext[5]};
Physical Surface("outlet")    = {ext[3]};
Physical Surface("bottomWall")= {ext[2], ext[9], ext[10]};
Physical Surface("topWall")   = {ext[4], ext[8], ext[7]};
Physical Surface("strut")     = {ext[11], ext[12], ext[13], ext[14], ext[15], ext[16]};
Physical Surface("frontAndBack") = {1, ext[0]};

+---------------------------------------------------
+  Swift-Cut Plasma (Mach4) - mm
+  For Vectric Cut2D style post processors
+---------------------------------------------------

POST_NAME = "Swift-Cut Plasma Mach4 (mm) (*.tap)"
FILE_EXTENSION = "tap"
UNITS = "MM"
LINE_ENDING = "[13][10]"
COMMENTS = "YES"
SHOW_EDITOR = "NO"

+---------------------------------------------------
+  Program header
+---------------------------------------------------
begin HEADER

"(File: [FILE_NAME])"
"(Post: Swift-Cut Plasma Mach4 mm)"
"(Date: [DATE] [TIME])"
"G21"
"G90"
"G17"
"G40"
"G49"
"G80"
"G94"
"M5"

end HEADER

+---------------------------------------------------
+  Toolpath header
+---------------------------------------------------
begin TOOLPATH

"(Toolpath: [TOOLPATH_NAME])"
"(Material: [THICKNESS])"
"(Feed: [FC])"

end TOOLPATH

+---------------------------------------------------
+  First plunge / pierce
+  Edit pierce and cut heights/delay to match your process.
+---------------------------------------------------
begin FIRST_PLUNGE

"G0 Z5.000"
"G1 Z1.500 F600.0"
"M3"
"G4 P0.60"
"G1 Z1.000 F300.0"

end FIRST_PLUNGE

+---------------------------------------------------
+  Plunge between contours
+---------------------------------------------------
begin PLUNGE_MOVE

"G0 Z5.000"
"G1 Z1.500 F600.0"
"M3"
"G4 P0.60"
"G1 Z1.000 F300.0"

end PLUNGE_MOVE

+---------------------------------------------------
+  Retract / end contour
+---------------------------------------------------
begin RETRACT_MOVE

"M5"
"G0 Z5.000"

end RETRACT_MOVE

+---------------------------------------------------
+  Motion blocks
+---------------------------------------------------
begin FIRST_FEED_MOVE

"G1[X][Y][F]"

end FIRST_FEED_MOVE

begin FEED_MOVE

"G1[X][Y]"

end FEED_MOVE

begin RAPID_MOVE

"G0[X][Y]"

end RAPID_MOVE

begin ARC_CW_MOVE

"G2[X][Y][I][J]"

end ARC_CW_MOVE

begin ARC_CCW_MOVE

"G3[X][Y][I][J]"

end ARC_CCW_MOVE

+---------------------------------------------------
+  Program footer
+---------------------------------------------------
begin FOOTER

"M5"
"G0 Z10.000"
"G0 X0 Y0"
"M30"

end FOOTER
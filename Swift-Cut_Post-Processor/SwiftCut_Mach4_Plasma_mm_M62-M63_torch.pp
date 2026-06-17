+---------------------------------------------------
+  Swift-Cut Plasma (Mach4) - mm, M62/M63 torch
+---------------------------------------------------

POST_NAME = "Swift-Cut Plasma Mach4 M62M63 (mm) (*.tap)"
FILE_EXTENSION = "tap"
UNITS = "MM"
LINE_ENDING = "[13][10]"
COMMENTS = "YES"
SHOW_EDITOR = "NO"

begin HEADER
"(File: [FILE_NAME])"
"(Post: Swift-Cut Plasma Mach4 M62M63 mm)"
"(Date: [DATE] [TIME])"
"G21"
"G90"
"G17"
"G40"
"G49"
"G80"
"G94"
"M63 P1"
end HEADER

begin TOOLPATH
"(Toolpath: [TOOLPATH_NAME])"
"(Feed: [FC])"
end TOOLPATH

begin FIRST_PLUNGE
"G0 Z5.000"
"G1 Z1.500 F600.0"
"M62 P1"
"G4 P0.60"
"G1 Z1.000 F300.0"
end FIRST_PLUNGE

begin PLUNGE_MOVE
"G0 Z5.000"
"G1 Z1.500 F600.0"
"M62 P1"
"G4 P0.60"
"G1 Z1.000 F300.0"
end PLUNGE_MOVE

begin RETRACT_MOVE
"M63 P1"
"G0 Z5.000"
end RETRACT_MOVE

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

begin FOOTER
"M63 P1"
"G0 Z10.000"
"G0 X0 Y0"
"M30"
end FOOTER
; added the checked finish line as the project is also finished, so wanted to finish with that.
[org 0x0100]

jmp start

buf_seg     dw 0x4000 ; memory i'll be using to store all the 64kB as a segment to draw the next frame so the screen doesn't feel flickering.
lane        dw 1
speed       dw 0
distance    dw 0
score       dw 0
fuel        dw 100
time_left   dw 100
drag_count  dw 0
quit        dw 0
dash_acc    dw 0
dash_off    dw 0
last_tick   dw 0
road_dy     dw 0
road_half   dw 0
road_third  dw 0
road_center dw 0
edge_left_w dw 3
edge_right_w dw 3
div_left_w  dw 2
div_right_w dw 2
text_x      dw 0
text_y      dw 0
text_color  db 0
glyph_cols  dw 0
font_seg    dw 0
font_off    dw 0
glyph_buf   db 0, 0, 0, 0, 0, 0, 0, 0
font16_seg  dw 0
font16_off  dw 0
glyph16_buf db 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
big_scale   dw 1
big_color   dw 15
big_row     dw 0
num_buf     db 0, 0, 0, 0, 0, 0
ro2         dw 0
ri2         dw 0
key_up      db 0
key_down    db 0
key_left    db 0
key_right   db 0
key_space   db 0
key_esc     db 0
key_f       db 0
key_d       db 0
key_r       db 0
key_shift   db 0
key_ctrl    db 0
key_a       db 0
key_one     db 0
key_two     db 0
key_p       db 0
key_enter   db 0
f_held      db 0
d_held      db 0
r_held      db 0
left_held   db 0
right_held  db 0
old_off     dw 0
old_seg     dw 0
pattern_pos dw 0
bounce      dw 0
reversing   dw 0
car_acc     dw 0
lane_pos    dw 8
car_x       dw 0
car_w       dw 0
car_h       dw 0
car_top     dw 0
car_bot     dw 0
car_lw      dw 0
result      dw 0
dist_acc    dw 0
fuel_acc    dw 0
time_count  dw 0
time_top    dw 0
restart     dw 0
score_half  dw 0
level       dw 1
park_dist   dw 256
park_x      dw 0
park_acc    dw 0
map_rec     dw 0, 0, 0, 0, 0
bay_top     dw 0
bay_bot     dw 0
bay_cx      dw 0
touched     dw 0
hit_now     dw 0
sensor_gap  dw 999
sensor_lit  dw 0
prev_dist   dw 0
prev_x      dw 0
obj_db      dw 0
obj_dt      dw 0
rev_speed   dw 0
blink_count dw 0
park_ready  dw 0
spoke_dir   dw 0
road_step   dw 0
tree_x      dw 0
tree_s      dw 0
tree_t      dw 0
tree_bot    dw 0
bay_good    dw 0
bay_col     dw 14
bay_bw      dw 2
bay_ly      dw 0
bay_half    dw 0
fin_bot     dw 0
fin_half    dw 0
fin_third   dw 0
fin_h       dw 0
fin_sq      dw 0
fin_row     dw 0
fin_i       dw 0

; lane, distance z (screen dy = 5200 / z - 5), color, push (how far a hit car was knocked ahead)
; z stays between 44 and 493 and wraps both ways, cars are 150 apart
cars:
    dw 2, 250, 40, 0
    dw 0, 400, 41, 0
    dw 2, 100, 42, 0

; roadside trees: lane value (-10 left side, 26 right side), distance z (44 to 523, wraps by 480)
trees:
    dw -10, 80
    dw 26, 140
    dw -10, 200
    dw 26, 260
    dw -10, 320
    dw 26, 380
    dw -10, 440
    dw 26, 500

lane_pattern db 1, 0, 2, 1, 2, 0, 1, 2, 0, 2, 1, 0

s_dist  db 'DIST ', 0
s_dist2 db '/1000 m', 0
s_score db 'SCORE ', 0
s_time  db 'Time', 0
s_kmh   db 'km/h', 0
s_win   db 'Level Complete', 0
s_timeup db "Time's Up", 0
s_nofuel db 'Out of Fuel', 0
s_restart db 'R to restart', 0
s_exit  db 'SPACE to exit', 0
s_paused db 'PAUSED', 0
s_resume db 'P to resume', 0
s_tomenu db 'Esc to menu', 0
s_banner db 'PARKING - LEVEL 2', 0
s_sensor db 'SENSOR ', 0
s_meter db ' m', 0
s_dot   db '.', 0
s_none  db '--', 0
s_p     db 'P', 0
s_noob1 db "NOOB, Can't even complete", 0
s_noob2 db 'this without a hit', 0
s_lowfuel db 'LOW FUEL', 0
s_enter db 'Press ENTER to park', 0

; the first 4 colours of this list (from a tick-based start) go to the parked cars
park_colors db 15, 40, 42, 44, 45

; left, top, right, bottom, color (the colour is set by shuffle_cars)
park_cars:
    dw 62, 88, 98, 106, 15
    dw 118, 89, 134, 99, 15
    dw 188, 89, 204, 99, 15
    dw 222, 84, 274, 114, 15

; two cones: tip, upper, white band, lower, base
table_cones:
    dw 106, 100, 109, 104, 34
    dw 105, 104, 110, 108, 34
    dw 105, 108, 110, 110, 15
    dw 104, 110, 111, 114, 34
    dw 101, 114, 114, 118, 34
    dw 212, 100, 215, 104, 34
    dw 211, 104, 216, 108, 34
    dw 211, 108, 216, 110, 15
    dw 210, 110, 217, 114, 34
    dw 207, 114, 220, 118, 34

; sensor segment colours: green, yellow, red
sensor_colors db 38, 38, 38, 14, 14, 37, 37, 37

; the two cones as obstacles: left, top, right, bottom
cone_boxes:
    dw 101, 100, 114, 118
    dw 207, 100, 220, 118
sm_fuel db 0, 1, 2, 3, 9
sm_e    db 2, 9
sm_f    db 0, 9

small_font:
    db 0xE0, 0x80, 0xC0, 0x80, 0x80
    db 0xA0, 0xA0, 0xA0, 0xA0, 0xE0
    db 0xE0, 0x80, 0xC0, 0x80, 0xE0
    db 0x80, 0x80, 0x80, 0x80, 0xE0

; left, top, right, bottom, color
table_bg:
    dw 0, 0, 320, 87, 32
    dw 0, 87, 320, 165, 33

table_ui:
    dw 0, 165, 320, 200, 36
    dw 96, 172, 156, 197, 15
    dw 97, 173, 155, 196, 0
    dw 172, 177, 233, 188, 15
    dw 173, 178, 232, 187, 0

table_time:
    dw 10, 20, 12, 21, 0
    dw 9, 21, 13, 22, 0
    dw 8, 22, 14, 138, 0
    dw 9, 138, 13, 139, 0
    dw 10, 139, 12, 140, 0

; wheel ring rows 137 to 164: left1, right1, left2, right2
wheel_table:
    dw 300, 301, 0, 0
    dw 291, 310, 0, 0
    dw 288, 313, 0, 0
    dw 285, 316, 0, 0
    dw 283, 318, 0, 0
    dw 281, 292, 309, 320
    dw 279, 288, 313, 320
    dw 277, 286, 315, 320
    dw 276, 284, 317, 320
    dw 275, 282, 319, 320
    dw 273, 280, 0, 0
    dw 272, 279, 0, 0
    dw 271, 277, 0, 0
    dw 270, 276, 0, 0
    dw 269, 275, 0, 0
    dw 268, 274, 0, 0
    dw 268, 273, 0, 0
    dw 267, 272, 0, 0
    dw 266, 271, 0, 0
    dw 265, 270, 0, 0
    dw 265, 270, 0, 0
    dw 264, 269, 0, 0
    dw 264, 268, 0, 0
    dw 263, 268, 0, 0
    dw 263, 267, 0, 0
    dw 262, 267, 0, 0
    dw 262, 266, 0, 0
    dw 261, 266, 0, 0

bonnet_table:
    db 20, 34, 48, 59, 68, 76, 84, 90, 96, 102, 108, 113
    db 118, 123, 128, 132, 136, 141, 146, 151, 156, 160

; inside of the wheel ring, rows 165 to 199: half width (x from 300 - h to 300 + h)
wheel_inner:
    dw 35, 35, 36, 36, 36, 36, 37, 37, 37, 37, 37, 37, 37, 37, 37, 37, 37, 37
    dw 37, 37, 37, 37, 37, 36, 36, 36, 36, 35, 35, 34, 34, 33, 33, 32, 32

; wheel hub, rows 169 to 189: half width
hub_table:
    dw 0, 4, 6, 7, 8, 8, 9, 9, 9, 9, 10, 9, 9, 9, 9, 8, 8, 7, 6, 4, 0

; main menu: 134 rectangles (left, top, right, bottom, color)
menu_table:
    dw 0, 0, 320, 34, 47
    dw 0, 34, 320, 66, 48
    dw 0, 66, 320, 118, 32
    dw 36, 44, 66, 50, 15
    dw 42, 40, 58, 44, 15
    dw 46, 37, 54, 40, 15
    dw 32, 46, 70, 50, 15
    dw 262, 28, 292, 34, 15
    dw 268, 24, 284, 28, 15
    dw 272, 21, 280, 24, 15
    dw 258, 30, 296, 34, 15
    dw 150, 52, 180, 58, 15
    dw 156, 48, 172, 52, 15
    dw 160, 45, 168, 48, 15
    dw 146, 54, 184, 58, 15
    dw 0, 84, 26, 130, 49
    dw 22, 72, 48, 130, 49
    dw 44, 90, 70, 130, 49
    dw 66, 64, 84, 130, 49
    dw 80, 80, 110, 130, 49
    dw 106, 70, 128, 130, 49
    dw 124, 86, 150, 130, 49
    dw 146, 60, 166, 130, 49
    dw 162, 78, 192, 130, 49
    dw 188, 68, 212, 130, 49
    dw 208, 88, 232, 130, 49
    dw 228, 58, 250, 130, 49
    dw 246, 76, 276, 130, 49
    dw 272, 66, 296, 130, 49
    dw 292, 82, 320, 130, 49
    dw 0, 96, 30, 130, 50
    dw 4, 101, 7, 105, 52
    dw 18, 101, 21, 105, 52
    dw 11, 109, 14, 113, 52
    dw 4, 117, 7, 121, 52
    dw 11, 117, 14, 121, 52
    dw 18, 117, 21, 121, 52
    dw 34, 82, 70, 130, 51
    dw 45, 87, 48, 91, 52
    dw 52, 87, 55, 91, 52
    dw 38, 95, 41, 99, 52
    dw 45, 95, 48, 99, 52
    dw 59, 95, 62, 99, 52
    dw 38, 103, 41, 107, 52
    dw 52, 103, 55, 107, 52
    dw 59, 103, 62, 107, 52
    dw 45, 111, 48, 115, 52
    dw 52, 111, 55, 115, 52
    dw 38, 119, 41, 123, 52
    dw 52, 119, 55, 123, 52
    dw 59, 119, 62, 123, 52
    dw 74, 100, 96, 130, 50
    dw 78, 105, 81, 109, 52
    dw 85, 105, 88, 109, 52
    dw 78, 113, 81, 117, 52
    dw 85, 121, 88, 125, 52
    dw 224, 92, 252, 130, 51
    dw 235, 97, 238, 101, 52
    dw 242, 97, 245, 101, 52
    dw 228, 105, 231, 109, 52
    dw 242, 105, 245, 109, 52
    dw 235, 113, 238, 117, 52
    dw 242, 113, 245, 117, 52
    dw 228, 121, 231, 125, 52
    dw 235, 121, 238, 125, 52
    dw 256, 80, 290, 130, 50
    dw 260, 85, 263, 89, 52
    dw 267, 85, 270, 89, 52
    dw 281, 85, 284, 89, 52
    dw 260, 93, 263, 97, 52
    dw 274, 93, 277, 97, 52
    dw 281, 93, 284, 97, 52
    dw 267, 101, 270, 105, 52
    dw 274, 101, 277, 105, 52
    dw 260, 109, 263, 113, 52
    dw 267, 109, 270, 113, 52
    dw 281, 109, 284, 113, 52
    dw 260, 117, 263, 121, 52
    dw 274, 117, 277, 121, 52
    dw 281, 117, 284, 121, 52
    dw 294, 98, 320, 130, 51
    dw 305, 103, 308, 107, 52
    dw 298, 111, 301, 115, 52
    dw 305, 111, 308, 115, 52
    dw 312, 111, 315, 115, 52
    dw 305, 119, 308, 123, 52
    dw 100, 108, 124, 130, 51
    dw 111, 113, 114, 117, 52
    dw 118, 113, 121, 117, 52
    dw 104, 121, 107, 125, 52
    dw 111, 121, 114, 125, 52
    dw 196, 104, 220, 130, 50
    dw 207, 109, 210, 113, 52
    dw 214, 109, 217, 113, 52
    dw 200, 117, 203, 121, 52
    dw 207, 117, 210, 121, 52
    dw 0, 130, 320, 140, 53
    dw 0, 140, 320, 143, 59
    dw 0, 143, 320, 200, 35
    dw 4, 180, 22, 182, 15
    dw 40, 180, 58, 182, 15
    dw 76, 180, 94, 182, 15
    dw 112, 180, 130, 182, 15
    dw 148, 180, 166, 182, 15
    dw 184, 180, 202, 182, 15
    dw 220, 180, 238, 182, 15
    dw 256, 180, 274, 182, 15
    dw 292, 180, 310, 182, 15
    dw 92, 170, 232, 174, 57
    dw 100, 150, 226, 166, 34
    dw 96, 154, 100, 166, 34
    dw 226, 154, 230, 166, 34
    dw 98, 152, 100, 154, 34
    dw 226, 152, 228, 154, 34
    dw 104, 146, 214, 150, 34
    dw 196, 146, 222, 150, 34
    dw 120, 134, 192, 146, 34
    dw 126, 130, 184, 134, 34
    dw 124, 136, 154, 146, 54
    dw 158, 136, 186, 146, 54
    dw 155, 134, 157, 146, 55
    dw 186, 138, 192, 146, 54
    dw 100, 158, 226, 160, 55
    dw 222, 152, 228, 156, 56
    dw 96, 152, 100, 156, 37
    dw 160, 150, 168, 152, 55
    dw 28, 72, 148, 98, 15
    dw 30, 74, 146, 96, 58
    dw 30, 74, 146, 76, 34
    dw 172, 72, 292, 98, 15
    dw 174, 74, 290, 96, 58
    dw 174, 74, 290, 76, 34
    dw 112, 184, 208, 200, 36
    dw 114, 186, 206, 200, 58

; menu circles: x, y, outer radius, inner radius, color
menu_rings:
    dw 130, 166, 11, 0, 57
    dw 130, 166, 10, 5, 36
    dw 130, 166, 5, 0, 7
    dw 198, 166, 11, 0, 57
    dw 198, 166, 10, 5, 36
    dw 198, 166, 5, 0, 7

m_title db 'DR. DRIVING', 0
m_lite  db 'LITE', 0
m_opt1  db '1  HIGHWAY', 0
m_opt2  db '2  PARKING', 0
m_esc   db 'ESC  EXIT', 0

; menu texts (8x16 font): x, y, scale, color, text (outlines are the same text drawn shifted in a dark colour first)
menu_texts:
    dw 71, 6, 2, 36, m_title
    dw 73, 6, 2, 36, m_title
    dw 72, 5, 2, 36, m_title
    dw 72, 7, 2, 36, m_title
    dw 73, 7, 2, 36, m_title
    dw 74, 8, 2, 36, m_title
    dw 72, 6, 2, 34, m_title
    dw 223, 40, 1, 36, m_lite
    dw 225, 40, 1, 36, m_lite
    dw 224, 39, 1, 36, m_lite
    dw 224, 41, 1, 36, m_lite
    dw 225, 41, 1, 36, m_lite
    dw 226, 42, 1, 36, m_lite
    dw 224, 40, 1, 15, m_lite
    dw 48, 78, 1, 15, m_opt1
    dw 192, 78, 1, 15, m_opt2
    dw 124, 185, 1, 15, m_esc
; horizon skyline (drawn once): 107 rectangles
table_skyline:
    dw 0, 66, 15, 87, 49
    dw 13, 74, 29, 87, 49
    dw 27, 65, 37, 87, 49
    dw 35, 65, 53, 87, 49
    dw 51, 73, 66, 87, 49
    dw 64, 72, 74, 87, 49
    dw 72, 64, 85, 87, 49
    dw 83, 70, 94, 87, 49
    dw 92, 65, 108, 87, 49
    dw 106, 65, 119, 87, 49
    dw 117, 70, 135, 87, 49
    dw 133, 73, 143, 87, 49
    dw 141, 67, 152, 87, 49
    dw 150, 74, 170, 87, 49
    dw 168, 64, 187, 87, 49
    dw 185, 73, 204, 87, 49
    dw 202, 64, 218, 87, 49
    dw 216, 64, 229, 87, 49
    dw 227, 66, 245, 87, 49
    dw 243, 70, 257, 87, 49
    dw 255, 72, 267, 87, 49
    dw 265, 73, 276, 87, 49
    dw 274, 72, 288, 87, 49
    dw 286, 66, 306, 87, 49
    dw 304, 73, 315, 87, 49
    dw 313, 74, 320, 87, 49
    dw 0, 75, 11, 87, 50
    dw 2, 78, 4, 80, 52
    dw 6, 78, 8, 80, 52
    dw 2, 82, 4, 84, 52
    dw 6, 82, 8, 84, 52
    dw 18, 76, 38, 87, 51
    dw 20, 79, 22, 81, 52
    dw 28, 79, 30, 81, 52
    dw 32, 79, 34, 81, 52
    dw 20, 83, 22, 85, 52
    dw 28, 83, 30, 85, 52
    dw 32, 83, 34, 85, 52
    dw 43, 77, 60, 87, 51
    dw 49, 80, 51, 82, 52
    dw 53, 80, 55, 82, 52
    dw 57, 80, 59, 82, 52
    dw 64, 77, 78, 87, 51
    dw 66, 80, 68, 82, 52
    dw 84, 75, 108, 87, 51
    dw 98, 78, 100, 80, 52
    dw 90, 82, 92, 84, 52
    dw 98, 82, 100, 84, 52
    dw 115, 80, 136, 87, 51
    dw 117, 83, 119, 85, 52
    dw 121, 83, 123, 85, 52
    dw 129, 83, 131, 85, 52
    dw 133, 83, 135, 85, 52
    dw 139, 71, 160, 87, 51
    dw 141, 74, 143, 76, 52
    dw 149, 74, 151, 76, 52
    dw 153, 74, 155, 76, 52
    dw 157, 74, 159, 76, 52
    dw 145, 78, 147, 80, 52
    dw 149, 78, 151, 80, 52
    dw 153, 78, 155, 80, 52
    dw 149, 82, 151, 84, 52
    dw 153, 82, 155, 84, 52
    dw 157, 82, 159, 84, 52
    dw 165, 72, 180, 87, 50
    dw 167, 75, 169, 77, 52
    dw 171, 75, 173, 77, 52
    dw 175, 75, 177, 77, 52
    dw 167, 79, 169, 81, 52
    dw 175, 79, 177, 81, 52
    dw 167, 83, 169, 85, 52
    dw 171, 83, 173, 85, 52
    dw 175, 83, 177, 85, 52
    dw 186, 72, 203, 87, 50
    dw 188, 75, 190, 77, 52
    dw 192, 79, 194, 81, 52
    dw 196, 79, 198, 81, 52
    dw 200, 79, 202, 81, 52
    dw 188, 83, 190, 85, 52
    dw 192, 83, 194, 85, 52
    dw 200, 83, 202, 85, 52
    dw 205, 79, 222, 87, 50
    dw 207, 82, 209, 84, 52
    dw 215, 82, 217, 84, 52
    dw 228, 71, 240, 87, 50
    dw 234, 74, 236, 76, 52
    dw 230, 78, 232, 80, 52
    dw 234, 78, 236, 80, 52
    dw 230, 82, 232, 84, 52
    dw 234, 82, 236, 84, 52
    dw 248, 77, 267, 87, 51
    dw 250, 80, 252, 82, 52
    dw 254, 80, 256, 82, 52
    dw 258, 80, 260, 82, 52
    dw 262, 80, 264, 82, 52
    dw 271, 72, 290, 87, 50
    dw 273, 75, 275, 77, 52
    dw 281, 75, 283, 77, 52
    dw 281, 79, 283, 81, 52
    dw 273, 83, 275, 85, 52
    dw 281, 83, 283, 85, 52
    dw 294, 73, 318, 87, 51
    dw 312, 76, 314, 78, 52
    dw 296, 80, 298, 82, 52
    dw 300, 80, 302, 82, 52
    dw 308, 80, 310, 82, 52
    dw 312, 80, 314, 82, 52
; parking background: skyline, hedge and trees (drawn once): 105 rectangles
table_park_back:
    dw 0, 50, 17, 60, 49
    dw 15, 49, 32, 60, 49
    dw 30, 51, 48, 60, 49
    dw 46, 44, 59, 60, 49
    dw 57, 49, 75, 60, 49
    dw 73, 51, 93, 60, 49
    dw 91, 43, 103, 60, 49
    dw 101, 51, 118, 60, 49
    dw 116, 51, 128, 60, 49
    dw 126, 54, 144, 60, 49
    dw 142, 51, 162, 60, 49
    dw 160, 51, 179, 60, 49
    dw 177, 52, 194, 60, 49
    dw 192, 52, 211, 60, 49
    dw 209, 51, 221, 60, 49
    dw 219, 50, 229, 60, 49
    dw 227, 42, 238, 60, 49
    dw 236, 45, 246, 60, 49
    dw 244, 51, 257, 60, 49
    dw 255, 54, 265, 60, 49
    dw 263, 47, 280, 60, 49
    dw 278, 51, 295, 60, 49
    dw 293, 50, 306, 60, 49
    dw 304, 52, 317, 60, 49
    dw 315, 49, 320, 60, 49
    dw 0, 48, 9, 60, 51
    dw 6, 50, 8, 52, 52
    dw 12, 52, 28, 60, 50
    dw 18, 54, 20, 56, 52
    dw 31, 48, 49, 60, 51
    dw 33, 50, 35, 52, 52
    dw 45, 50, 47, 52, 52
    dw 33, 54, 35, 56, 52
    dw 41, 54, 43, 56, 52
    dw 55, 48, 73, 60, 50
    dw 61, 50, 63, 52, 52
    dw 65, 50, 67, 52, 52
    dw 69, 50, 71, 52, 52
    dw 65, 54, 67, 56, 52
    dw 69, 54, 71, 56, 52
    dw 76, 47, 88, 60, 51
    dw 82, 49, 84, 51, 52
    dw 82, 53, 84, 55, 52
    dw 78, 57, 80, 59, 52
    dw 92, 53, 110, 60, 50
    dw 94, 55, 96, 57, 52
    dw 102, 55, 104, 57, 52
    dw 119, 52, 140, 60, 50
    dw 121, 54, 123, 56, 52
    dw 125, 54, 127, 56, 52
    dw 137, 54, 139, 56, 52
    dw 144, 54, 159, 60, 51
    dw 146, 56, 148, 58, 52
    dw 165, 52, 178, 60, 50
    dw 167, 54, 169, 56, 52
    dw 175, 54, 177, 56, 52
    dw 183, 56, 200, 60, 51
    dw 204, 54, 225, 60, 50
    dw 210, 56, 212, 58, 52
    dw 214, 56, 216, 58, 52
    dw 229, 49, 244, 60, 50
    dw 235, 51, 237, 53, 52
    dw 239, 51, 241, 53, 52
    dw 231, 55, 233, 57, 52
    dw 235, 55, 237, 57, 52
    dw 239, 55, 241, 57, 52
    dw 251, 50, 267, 60, 51
    dw 253, 52, 255, 54, 52
    dw 253, 56, 255, 58, 52
    dw 257, 56, 259, 58, 52
    dw 270, 50, 284, 60, 51
    dw 272, 56, 274, 58, 52
    dw 280, 56, 282, 58, 52
    dw 287, 51, 300, 60, 51
    dw 289, 53, 291, 55, 52
    dw 293, 53, 295, 55, 52
    dw 297, 53, 299, 55, 52
    dw 289, 57, 291, 59, 52
    dw 297, 57, 299, 59, 52
    dw 305, 54, 319, 60, 51
    dw 0, 74, 320, 80, 60
    dw 19, 66, 22, 76, 62
    dw 15, 60, 26, 68, 61
    dw 17, 57, 24, 60, 61
    dw 14, 63, 27, 66, 60
    dw 71, 66, 74, 76, 62
    dw 67, 60, 78, 68, 61
    dw 69, 57, 76, 60, 61
    dw 66, 63, 79, 66, 60
    dw 123, 66, 126, 76, 62
    dw 119, 60, 130, 68, 61
    dw 121, 57, 128, 60, 61
    dw 118, 63, 131, 66, 60
    dw 175, 66, 178, 76, 62
    dw 171, 60, 182, 68, 61
    dw 173, 57, 180, 60, 61
    dw 170, 63, 183, 66, 60
    dw 227, 66, 230, 76, 62
    dw 223, 60, 234, 68, 61
    dw 225, 57, 232, 60, 61
    dw 222, 63, 235, 66, 60
    dw 279, 66, 282, 76, 62
    dw 275, 60, 286, 68, 61
    dw 277, 57, 284, 60, 61
    dw 274, 63, 287, 66, 60

; index, red, green, blue (0 to 63)
palette:
    db 32, 33, 51, 58
    db 33, 24, 41, 21
    db 34, 58, 30, 7
    db 35, 26, 26, 28
    db 36, 9, 9, 11
    db 37, 56, 17, 11
    db 38, 15, 50, 22
    db 39, 62, 50, 10
    db 40, 14, 26, 51
    db 41, 8, 37, 37
    db 42, 54, 11, 11
    db 43, 6, 28, 16
    db 44, 32, 10, 40
    db 45, 8, 40, 14
    db 46, 32, 0, 0
    db 47, 18, 36, 56
    db 48, 25, 44, 59
    db 49, 38, 46, 54
    db 50, 20, 26, 36
    db 51, 27, 31, 42
    db 52, 60, 54, 28
    db 53, 40, 40, 43
    db 54, 10, 20, 30
    db 55, 42, 18, 3
    db 56, 63, 48, 22
    db 57, 6, 6, 8
    db 58, 14, 17, 26
    db 59, 52, 56, 60
    db 60, 8, 26, 10
    db 61, 14, 36, 14
    db 62, 28, 17, 8

; push order: color, right, left, bottom, top
draw_rectangle:
    push bp
    mov bp, sp
    push ax
    push bx
    push cx
    push dx
    push di
    push es

    mov ax, [buf_seg]
    mov es, ax
    cld

    mov bx, [bp+6]
    sub bx, [bp+4]
    mov dx, [bp+10]
    sub dx, [bp+8]
    cmp dx, 0
    jbe rect_exit

    mov ax, [bp+4]
    mov cx, 320
    push dx
    mul cx
    pop dx
    add ax, [bp+8]
    mov di, ax

    mov al, [bp+12]
rect_row:
    cmp bx, 0
    jbe rect_exit
    mov cx, dx
    rep stosb
    add di, 320
    sub di, dx
    dec bx
    jmp rect_row
rect_exit:
    pop es
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    pop bp
    ret 10

; AX = left, CX = right, BX = y, DX = color (clipped to the screen)
span: ; a rectangle of height 1
    push ax
    push cx
    cmp ax, 0
    jge span_left_ok
    mov ax, 0
span_left_ok:
    cmp cx, 320
    jle span_right_ok
    mov cx, 320
span_right_ok:
    cmp cx, ax
    jle span_skip
    push dx
    push cx
    push ax
    mov ax, bx
    add ax, 1
    push ax
    push bx
    call draw_rectangle
span_skip:
    pop cx
    pop ax
    ret

; SI = table  (of data entries), CX = number of rectangles 
draw_table: ; works by calling draw_rectangle for each of the table values listed in the data section.
    push si
    push cx
table_loop:
    push word [si+8]
    push word [si+4]
    push word [si]
    push word [si+6]
    push word [si+2]
    call draw_rectangle
    add si, 10
    loop table_loop
    pop cx
    pop si
    ret

; road rows 87 to 164, shifted by the lane, 3 lanes, dashes in perspective (solid near the horizon)
draw_road:
    push ax
    push bx
    push cx
    push dx
    push si

    mov bx, 87
road_row:
    mov ax, bx
    sub ax, 87
    mov [road_dy], ax
    mov word [edge_left_w], 3
    mov word [edge_right_w], 3
    mov word [div_left_w], 2
    mov word [div_right_w], 2
    cmp ax, 24
    jae road_width_lane
    mov word [edge_left_w], 2
    mov word [edge_right_w], 2
    mov word [div_left_w], 1
    mov word [div_right_w], 1
    jmp road_width_done
road_width_lane:
    cmp word [lane_pos], 4
    ja road_width_lane2
    mov word [edge_right_w], 5
    mov word [div_right_w], 4
road_width_lane2:
    cmp word [lane_pos], 12
    jb road_width_done
    mov word [edge_left_w], 5
    mov word [div_left_w], 4
road_width_done:
    mov cx, ax
    shr cx, 1
    add cx, ax
    mov dx, ax
    shr dx, 3
    add cx, dx
    add cx, 8
    mov [road_half], cx

    mov ax, cx
    mov dx, 0
    mov cx, 3
    div cx
    mov [road_third], ax

    mov si, 160
    mov cx, [lane_pos]
    cmp cx, 8
    jb road_shift_right
    sub cx, 8
    mul cx
    shr ax, 2
    sub si, ax
    jmp road_center_done
road_shift_right:
    mov cx, 8
    sub cx, [lane_pos]
    mul cx
    shr ax, 2
    add si, ax
road_center_done:
    mov [road_center], si

    mov ax, si
    sub ax, [road_half]
    mov cx, si
    add cx, [road_half]
    mov dx, 35
    call span

    mov ax, [road_center]
    sub ax, [road_half]
    mov cx, ax
    add cx, [edge_left_w]
    mov dx, 15
    call span

    mov cx, [road_center]
    add cx, [road_half]
    mov ax, cx
    sub ax, [edge_right_w]
    mov dx, 15
    call span

    mov cx, [road_dy]
    cmp cx, 15
    jbe road_dash
    add cx, 5
    mov ax, 5200
    mov dx, 0
    div cx
    add ax, [dash_off]
    and ax, 31
    cmp ax, 15
    ja road_next
road_dash:

    mov ax, [road_center]
    sub ax, [road_third]
    mov cx, ax
    add cx, [div_left_w]
    mov dx, 15
    call span

    mov ax, [road_center]
    add ax, [road_third]
    mov cx, ax
    add cx, [div_right_w]
    mov dx, 15
    call span
road_next:
    add bx, 1
    cmp bx, 164
    jbe road_row

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; checkered finish line across the road, in view during the last 70 m
; road distance z = (metres left * 80 - dist_acc) / 12 + 62, so it reaches the bonnet at 1000 m
; two rows of 8 black and white squares; each screen row follows the road width there
draw_finish:
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov ax, 1000
    sub ax, [distance]
    cmp ax, 0
    jne fin_some_left
    jmp fin_end
fin_some_left:
    cmp ax, 70
    jbe fin_near
    jmp fin_end
fin_near:
    mov cx, 80
    mul cx
    sub ax, [dist_acc]
    mov dx, 0
    mov cx, 12
    div cx
    add ax, 62
    mov cx, ax
    mov ax, 5200
    mov dx, 0
    div cx
    sub ax, 5
    cmp ax, 2
    jge fin_visible
    jmp fin_end
fin_visible:
    mov bx, ax
    add ax, 87
    mov [fin_bot], ax
    mov ax, bx
    shr ax, 1
    add ax, bx
    mov dx, bx
    shr dx, 3
    add ax, dx
    add ax, 8
    mov [fin_half], ax
    mov dx, 0
    mov cx, 3
    div cx
    mov [fin_third], ax
    mov dx, 0
    mov cx, 4
    div cx
    add ax, 1
    mov [fin_h], ax

    mov word [fin_row], 0
fin_row_loop:
    mov ax, [fin_h]
    mul word [fin_row]
    mov di, [fin_bot]
    sub di, ax
    mov bx, di
    sub bx, [fin_h]
fin_y_loop:
    cmp bx, di
    jae fin_row_next
    cmp bx, 165
    jae fin_row_next
    mov ax, bx
    sub ax, 87
    mov cx, ax
    shr cx, 1
    add cx, ax
    mov dx, ax
    shr dx, 3
    add cx, dx
    add cx, 8
    mov [fin_half], cx
    mov ax, cx
    mov dx, 0
    mov cx, 3
    div cx
    mov [fin_third], ax
    mov ax, 8
    sub ax, [lane_pos]
    imul word [fin_third]
    mov cx, 4
    idiv cx
    add ax, 160
    sub ax, [fin_half]
    mov si, ax
    mov word [fin_i], 0
fin_sq_loop:
    mov ax, [fin_i]
    mul word [fin_half]
    shr ax, 2
    add ax, si
    mov [fin_sq], ax
    mov ax, [fin_i]
    add ax, 1
    mul word [fin_half]
    shr ax, 2
    add ax, si
    mov cx, ax
    mov dx, 15
    mov ax, [fin_i]
    add ax, [fin_row]
    and ax, 1
    jz fin_white
    mov dx, 0
fin_white:
    mov ax, [fin_sq]
    call span
    add word [fin_i], 1
    cmp word [fin_i], 8
    jb fin_sq_loop
    add bx, 1
    jmp fin_y_loop
fin_row_next:
    add word [fin_row], 1
    cmp word [fin_row], 2
    jb fin_row_loop
fin_end:
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; AX = left, CX = right, BX = top, DI = bottom, DX = color
fill_rows:
    push bx
fill_rows_loop:
    cmp bx, di
    jae fill_rows_done
    cmp bx, 165
    jae fill_rows_done
    call span
    add bx, 1
    jmp fill_rows_loop
fill_rows_done:
    pop bx
    ret

; SI = car record, drawn with the same perspective as the road
draw_car:
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov cx, [si+2]
    add cx, [si+6]
    mov ax, 5200
    mov dx, 0
    div cx
    sub ax, 5
    mov bx, ax
    cmp bx, 8
    jl draw_car_end
    mov ax, bx
    add ax, 87
    mov [car_bot], ax

    mov ax, bx
    shr ax, 1
    add ax, bx
    mov dx, bx
    shr dx, 3
    add ax, dx
    add ax, 8
    mov dx, 0
    mov cx, 3
    div cx
    mov dx, ax
    shr dx, 1
    add dx, 2
    mov [car_w], dx
    mov cx, [si]
    shl cx, 3
    mov bx, 160
    cmp cx, [lane_pos]
    jb car_x_left
    sub cx, [lane_pos]
    mul cx
    shr ax, 2
    add bx, ax
    jmp car_x_done
car_x_left:
    mov dx, [lane_pos]
    sub dx, cx
    mov cx, dx
    mul cx
    shr ax, 2
    sub bx, ax
car_x_done:
    mov [car_x], bx

    mov ax, [car_w]
    add ax, 2
    mov [car_h], ax
    mov bx, [car_bot]
    sub bx, ax
    mov [car_top], bx

    mov ax, [car_x]
    sub ax, [car_w]
    mov cx, [car_x]
    add cx, [car_w]
    mov bx, [car_top]
    mov di, [car_bot]
    mov dx, [si+4]
    call fill_rows

    mov dx, [car_w]
    shr dx, 1
    mov ax, [car_w]
    shr ax, 3
    add dx, ax
    add dx, 1
    mov ax, [car_x]
    sub ax, dx
    mov cx, [car_x]
    add cx, dx
    mov bx, [car_h]
    shr bx, 3
    add bx, [car_top]
    mov di, [car_h]
    shr di, 1
    add di, [car_top]
    mov dx, 0
    call fill_rows

    mov ax, [car_h]
    mov dx, 0
    mov cx, 6
    div cx
    mov di, [car_bot]
    sub di, ax
    mov bx, di
    sub bx, ax
    sub bx, 1
    mov dx, [car_w]
    shr dx, 2
    add dx, 1
    mov [car_lw], dx
    mov ax, [car_x]
    sub ax, [car_w]
    add ax, 1
    mov cx, ax
    add cx, [car_lw]
    mov dx, 4
    cmp word [si+4], 42
    jne car_light_color
    mov dx, 14
car_light_color:
    call fill_rows
    mov cx, [car_x]
    add cx, [car_w]
    sub cx, 1
    mov ax, cx
    sub ax, [car_lw]
    call fill_rows

draw_car_end:
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

draw_cars:
    push cx
    push si
    mov si, cars
    mov cx, 3
draw_cars_loop:
    call draw_car
    add si, 8
    loop draw_cars_loop
    pop si
    pop cx
    ret

; SI = car record: takes the next lane from the pattern
new_lane:
    push ax
    push bx
    mov word [si+6], 0
    mov bx, [pattern_pos]
    mov al, [lane_pattern+bx]
    mov ah, 0
    mov [si], ax
    add bx, 1
    cmp bx, 12
    jb new_lane_store
    mov bx, 0
new_lane_store:
    mov [pattern_pos], bx
    pop bx
    pop ax
    ret

; the part of the steering wheel ring that sits above the dashboard
draw_wheel_top:
    push ax
    push bx
    push cx
    push dx
    push si

    mov si, wheel_table
    mov bx, 137
    mov cx, 28
wheel_loop:
    push cx
    mov ax, [si]
    mov cx, [si+2]
    mov dx, 0
    call span
    mov ax, [si+4]
    mov cx, [si+6]
    mov dx, 0
    call span
    add si, 8
    add bx, 1
    pop cx
    loop wheel_loop

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret


; spokes and hub: tilted while Left or Right is held (slope 3/8, about 20 degrees)
; spoke_dir: 1 = left, -1 = right, 0 = straight; spoke centre y = 179 - (x - 300) * 3 / 8 * spoke_dir
draw_wheel_spokes:
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov si, wheel_inner
    mov bx, 165
ws_inner:
    mov ax, 300
    sub ax, [si]
    mov cx, 300
    add cx, [si]
    add cx, 1
    mov dx, 36
    call span
    add si, 2
    add bx, 1
    cmp bx, 200
    jb ws_inner

    mov word [spoke_dir], 0
    mov al, [key_left]
    cmp al, [key_right]
    je ws_dir_done
    cmp byte [key_left], 0
    je ws_dir_right
    mov word [spoke_dir], 1
    jmp ws_dir_done
ws_dir_right:
    mov word [spoke_dir], -1
ws_dir_done:

    mov di, 262
ws_spoke:
    mov ax, di
    sub ax, 300
    mov cx, 3
    imul cx
    mov cx, 8
    idiv cx
    imul word [spoke_dir]
    mov bx, 179
    sub bx, ax
    push word 0
    mov ax, di
    add ax, 1
    push ax
    push di
    mov ax, bx
    add ax, 3
    push ax
    sub bx, 2
    push bx
    call draw_rectangle
    add di, 1
    cmp di, 320
    jb ws_spoke

    mov si, hub_table
    mov bx, 169
ws_hub:
    mov ax, 300
    sub ax, [si]
    mov cx, 300
    add cx, [si]
    add cx, 1
    mov dx, 7
    call span
    add si, 2
    add bx, 1
    cmp bx, 190
    jb ws_hub

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

draw_bonnet:
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov si, bonnet_table
    mov bx, 143
    mov cx, 22
bonnet_loop:
    push cx
    mov ah, 0
    mov al, [si]
    add si, 1
    mov di, ax
    mov ax, 160
    sub ax, di
    mov cx, 160
    add cx, di
    mov dx, 34
    call span
    add bx, 1
    pop cx
    loop bonnet_loop

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

draw_ring:
    push bp
    mov bp, sp
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push es

    mov ax, [buf_seg]
    mov es, ax

    mov ax, [bp+8]
    mul ax
    mov [ro2], ax
    mov ax, [bp+10]
    mul ax
    mov [ri2], ax

    mov si, [bp+6]
    sub si, [bp+8]
ring_y:
    mov di, [bp+4]
    sub di, [bp+8]
ring_x:
    cmp di, 319
    jbe ring_x_ok
    jmp ring_next
ring_x_ok:
    cmp si, 199
    jbe ring_y_ok
    jmp ring_next
ring_y_ok:
    mov ax, di
    mov bx, [bp+4]
    cmp ax, bx
    jbe ring_dx_neg
    sub ax, bx
    jmp ring_dx_done
ring_dx_neg:
    sub bx, ax
    mov ax, bx
ring_dx_done:
    mul ax
    mov bx, ax

    mov ax, si
    mov cx, [bp+6]
    cmp ax, cx
    jbe ring_dy_neg
    sub ax, cx
    jmp ring_dy_done
ring_dy_neg:
    sub cx, ax
    mov ax, cx
ring_dy_done:
    mul ax
    add bx, ax

    cmp bx, [ro2]
    jbe ring_inside
    jmp ring_next
ring_inside:
    mov ax, [ri2]
    cmp ax, bx
    jbe ring_plot
    jmp ring_next
ring_plot:
    mov ax, si
    mov cx, 320
    mul cx
    add ax, di
    mov bx, ax
    mov al, [bp+12]
    mov [es:bx], al
ring_next:
    add di, 1
    mov ax, [bp+4]
    add ax, [bp+8]
    cmp di, ax
    jbe ring_x
    add si, 1
    mov ax, [bp+6]
    add ax, [bp+8]
    cmp si, ax
    jbe ring_y

    pop es
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    pop bp
    ret 10

set_palette:
    push ax
    push cx
    push dx
    push si
    mov si, palette
    mov cx, 31
palette_loop:
    mov al, [si]
    mov dx, 0x3C8
    out dx, al
    mov dx, 0x3C9
    mov al, [si+1]
    out dx, al
    mov al, [si+2]
    out dx, al
    mov al, [si+3]
    out dx, al
    add si, 4
    loop palette_loop
    pop si
    pop dx
    pop cx
    pop ax
    ret

draw_glyph:
    push ax
    push bx
    push cx
    push dx
    push di
glyph_row:
    mov al, [bx]
    mov cx, [glyph_cols]
    push di
glyph_col:
    cmp al, 127
    jbe glyph_skip
    mov ah, [text_color]
    mov [es:di], ah
glyph_skip:
    add al, al
    add di, 1
    loop glyph_col
    pop di
    add di, 320
    add bx, 1
    sub dx, 1
    cmp dx, 0
    jbe glyph_end
    jmp glyph_row
glyph_end:
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

print_small:
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push es

    mov ax, [buf_seg]
    mov es, ax
    mov word [glyph_cols], 3
small_char:
    mov al, [si]
    cmp al, 8
    jbe small_draw
    jmp small_done
small_draw:
    mov ah, 0
    mov bx, ax
    add ax, ax
    add ax, ax
    add ax, bx
    add ax, small_font
    mov bx, ax
    mov ax, [text_y]
    mov cx, 320
    mul cx
    add ax, [text_x]
    mov di, ax
    mov dx, 5
    call draw_glyph
    add word [text_x], 4
    add si, 1
    jmp small_char
small_done:
    pop es
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; DH = row, DL = column, BL = color, SI = text
print_at:
    push ax
    mov [text_color], bl
    mov al, dl
    mov ah, 0
    add ax, ax
    add ax, ax
    add ax, ax
    mov [text_x], ax
    mov al, dh
    mov ah, 0
    add ax, ax
    add ax, ax
    add ax, ax
    mov [text_y], ax
    pop ax
    call print_text
    ret

; SI = text, drawn at text_x, text_y (text_x moves on ...)
print_text:
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push es

    mov word [glyph_cols], 8
print_char:
    mov al, [si]
    cmp al, 0
    jbe print_done
    mov ah, 0
    add ax, ax
    add ax, ax
    add ax, ax
    add ax, [font_off]
    mov bx, ax
    mov es, [font_seg]
    mov di, glyph_buf
    mov cx, 8
copy_font:
    mov al, [es:bx]
    mov [di], al
    add bx, 1
    add di, 1
    loop copy_font
    mov ax, [buf_seg]
    mov es, ax
    mov ax, [text_y]
    mov cx, 320
    mul cx
    add ax, [text_x]
    mov di, ax
    mov bx, glyph_buf
    mov dx, 8
    call draw_glyph
    add word [text_x], 8
    add si, 1
    jmp print_char
print_done:
    pop es
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; AX = number, CX = minimum digits, returns SI = text
number_to_text:
    push ax
    push bx
    push cx
    push dx
    push di
    mov si, cx
    mov di, num_buf
    add di, 5
    mov byte [di], 0
    mov cx, 5
number_digit:
    mov dx, 0
    mov bx, 10
    div bx
    add dl, 48
    sub di, 1
    mov [di], dl
    loop number_digit
    mov bx, 5
    sub bx, si
    mov si, num_buf
number_skip:
    cmp bx, 0
    jbe number_done
    cmp byte [si], 48
    jne number_done
    add si, 1
    sub bx, 1
    jmp number_skip
number_done:
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

get_font:
    push ax
    push bx
    push cx
    push dx
    push bp
    push es
    mov ax, 0x1130
    mov bh, 3
    int 0x10
    mov [font_seg], es
    mov [font_off], bp
    pop es
    pop bp
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; 8x16 BIOS font (int 10h AX=1130h, BH=6 gives its address in ES:BP)
get_font16:
    push ax
    push bx
    push cx
    push dx
    push bp
    push es
    mov ax, 0x1130
    mov bh, 6
    int 0x10
    mov [font16_seg], es
    mov [font16_off], bp
    pop es
    pop bp
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; SI = text in the 8x16 font at text_x, text_y; every font pixel is a big_scale x big_scale square of big_color
print_big:
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push es
big_char:
    mov al, [si]
    cmp al, 0
    je big_done
    mov ah, 0
    shl ax, 4
    add ax, [font16_off]
    mov bx, ax
    mov es, [font16_seg]
    mov di, glyph16_buf
    mov cx, 16
big_copy:
    mov al, [es:bx]
    mov [di], al
    add bx, 1
    add di, 1
    loop big_copy
    mov di, glyph16_buf
    mov dx, [text_y]
    mov word [big_row], 16
big_row_loop:
    mov al, [di]
    mov bx, [text_x]
    mov cx, 8
big_bit:
    cmp al, 127
    jbe big_skip
    push ax
    push word [big_color]
    mov ax, bx
    add ax, [big_scale]
    push ax
    push bx
    mov ax, dx
    add ax, [big_scale]
    push ax
    push dx
    call draw_rectangle
    pop ax
big_skip:
    add al, al
    add bx, [big_scale]
    loop big_bit
    add dx, [big_scale]
    add di, 1
    sub word [big_row], 1
    jnz big_row_loop
    mov ax, [big_scale]
    shl ax, 3
    add [text_x], ax
    add si, 1
    jmp big_char
big_done:
    pop es
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; draws everything that never changes
draw_static:
    push ax
    push bx
    push cx
    push dx
    push si

    mov si, table_bg
    mov cx, 2
    call draw_table
    mov si, table_skyline
    mov cx, 107
    call draw_table
    mov si, table_ui
    mov cx, 5
    call draw_table

    push word 0
    push word 38
    push word 42
    push word 179
    push word 300
    call draw_ring
    push word 7
    push word 0
    push word 10
    push word 179
    push word 300
    call draw_ring

    mov dh, 1
    mov dl, 0
    mov bl, 15
    mov si, s_time
    call print_at
    mov dh, 23
    mov dl, 14
    mov bl, 15
    mov si, s_kmh
    call print_at

    mov byte [text_color], 15
    mov word [text_x], 173
    mov word [text_y], 170
    mov si, sm_fuel
    call print_small
    mov word [text_x], 173
    mov word [text_y], 191
    mov si, sm_e
    call print_small
    mov word [text_x], 230
    mov word [text_y], 191
    mov si, sm_f
    call print_small

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

draw_hud:
    push ax
    push bx
    push cx
    push dx
    push si

    push word 32
    push word 200
    push word 32
    push word 16
    push word 0
    call draw_rectangle

    mov dh, 0
    mov dl, 5
    mov bl, 15
    mov si, s_dist
    call print_at
    mov ax, [distance]
    mov cx, 1
    call number_to_text
    call print_text
    mov si, s_dist2
    call print_text

    mov dh, 1
    mov dl, 5
    mov bl, 39
    mov si, s_score
    call print_at
    mov ax, [score]
    mov cx, 1
    call number_to_text
    call print_text

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

draw_speed:
    push ax
    push bx
    push cx
    push dx
    push si

    push word 0
    push word 136
    push word 112
    push word 184
    push word 176
    call draw_rectangle

    mov ax, [speed]
    cmp word [reversing], 0
    je speed_shown
    mov ax, [rev_speed]
speed_shown:
    mov cx, 3
    call number_to_text
    mov dh, 22
    mov dl, 14
    mov bl, 39
    call print_at

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; everything that changes, drawn into the back buffer
draw_frame:
    push word 33
    push word 320
    push word 0
    push word 165
    push word 87
    call draw_rectangle

    call draw_road
    call draw_finish
    call draw_trees
    call draw_cars
    call draw_bonnet
    call draw_wheel_top
    call draw_wheel_spokes

    mov si, table_time
    mov cx, 5
    call draw_table
    call draw_time_fill

    call draw_hud
    call draw_speed
    call draw_fuel
    call draw_low_fuel
    ret

; red fill of the time bar, top y = 140 - time_left * 6 / 5
draw_time_fill:
    push ax
    push bx
    push cx
    push dx
    push di

    mov ax, [time_left]
    mov bx, 6
    mul bx
    mov dx, 0
    mov bx, 5
    div bx
    mov bx, 140
    sub bx, ax
    mov [time_top], bx

    cmp bx, 22
    jae tf_main
    mov bx, 22
tf_main:
    mov ax, 8
    mov cx, 14
    mov di, 138
    mov dx, 37
    call fill_rows

    cmp word [time_top], 21
    ja tf_row138
    mov ax, 9
    mov cx, 13
    mov bx, 21
    mov dx, 37
    call span
    cmp word [time_top], 20
    ja tf_row138
    mov ax, 10
    mov cx, 12
    mov bx, 20
    mov dx, 37
    call span
tf_row138:
    cmp word [time_top], 138
    ja tf_done
    mov ax, 9
    mov cx, 13
    mov bx, 138
    mov dx, 37
    call span
    cmp word [time_top], 139
    ja tf_done
    mov ax, 10
    mov cx, 12
    mov bx, 139
    mov dx, 37
    call span
tf_done:
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; fuel fill, right edge x = 173 + fuel * 59 / 100: green, yellow <= 60, orange <= 30, red <= 15, maroon <= 5
draw_fuel:
    push ax
    push bx
    push cx
    push dx

    push word 0
    push word 232
    push word 173
    push word 187
    push word 178
    call draw_rectangle

    mov ax, [fuel]
    mov bx, 59
    mul bx
    mov bx, 100
    mov dx, 0
    div bx
    add ax, 173
    mov cx, ax
    mov dx, 38
    cmp word [fuel], 60
    ja fuel_color_done
    mov dx, 14
    cmp word [fuel], 30
    ja fuel_color_done
    mov dx, 34
    cmp word [fuel], 15
    ja fuel_color_done
    mov dx, 37
    cmp word [fuel], 5
    ja fuel_color_done
    mov dx, 46
fuel_color_done:
    push dx
    push cx
    push word 173
    push word 187
    push word 178
    call draw_rectangle

    pop dx
    pop cx
    pop bx
    pop ax
    ret

; blinking LOW FUEL in the middle of the sky when fuel <= 15 (on 8 frames, off 8 frames)
draw_low_fuel:
    push ax
    push bx
    push dx
    push si
    push word 32
    push word 200
    push word 120
    push word 50
    push word 38
    call draw_rectangle
    add word [blink_count], 1
    cmp word [fuel], 15
    ja lf_done
    mov ax, [blink_count]
    and ax, 8
    jnz lf_done
    mov dh, 5
    mov dl, 16
    mov bl, 37
    mov si, s_lowfuel
    call print_at
lf_done:
    pop si
    pop dx
    pop bx
    pop ax
    ret

; reverse speed climbs 1 per frame up to 15 while reversing, 0 otherwise
update_rev_speed:
    cmp word [reversing], 0
    jne urs_up
    mov word [rev_speed], 0
    ret
urs_up:
    cmp word [rev_speed], 15
    jae urs_done
    add word [rev_speed], 1
urs_done:
    ret

; waits for the vertical retrace, then copies the back buffer to the screen
flip:
    push ax
    push cx
    push dx
    push si
    push di
    push ds
    push es

    mov dx, 0x3DA
flip_wait1:
    in al, dx
    and al, 8
    jne flip_wait1
flip_wait2:
    in al, dx
    and al, 8
    je flip_wait2

    mov ax, [buf_seg]
    mov ds, ax
    mov ax, 0xA000
    mov es, ax
    mov si, 0
    mov di, 0
    mov cx, 32000
    cld
    rep movsw

    pop es
    pop ds
    pop di
    pop si
    pop dx
    pop cx
    pop ax
    ret

; keyboard handler: remembers which keys are held down (scan code + 128 = released)
key_isr:
    push ax
    push ds
    push cs
    pop ds
    in al, 0x60
    mov ah, 1
    cmp al, 128
    jb isr_scan
    mov ah, 0
    sub al, 128
isr_scan:
    cmp al, 0x48
    jne isr_not_up
    mov [key_up], ah
isr_not_up:
    cmp al, 0x50
    jne isr_not_down
    mov [key_down], ah
isr_not_down:
    cmp al, 0x4B
    jne isr_not_left
    mov [key_left], ah
isr_not_left:
    cmp al, 0x4D
    jne isr_not_right
    mov [key_right], ah
isr_not_right:
    cmp al, 0x39
    jne isr_not_space
    mov [key_space], ah
isr_not_space:
    cmp al, 0x01
    jne isr_not_esc
    mov [key_esc], ah
isr_not_esc:
    cmp al, 0x21
    jne isr_not_f
    mov [key_f], ah
isr_not_f:
    cmp al, 0x20
    jne isr_not_d
    mov [key_d], ah
isr_not_d:
    cmp al, 0x13
    jne isr_not_r
    mov [key_r], ah
isr_not_r:
    cmp al, 0x2A
    jne isr_not_shift
    mov [key_shift], ah
isr_not_shift:
    cmp al, 0x1D
    jne isr_not_ctrl
    mov [key_ctrl], ah
isr_not_ctrl:
    cmp al, 0x1E
    jne isr_not_a
    mov [key_a], ah
isr_not_a:
    cmp al, 0x02
    jne isr_not_one
    mov [key_one], ah
isr_not_one:
    cmp al, 0x03
    jne isr_not_two
    mov [key_two], ah
isr_not_two:
    cmp al, 0x19
    jne isr_not_p
    mov [key_p], ah
isr_not_p:
    cmp al, 0x1C
    jne isr_end
    mov [key_enter], ah
isr_end:
    mov al, 0x20
    out 0x20, al
    pop ds
    pop ax
    iret

install_keys:
    push ax
    push bx
    push dx
    push es
    mov ax, 0x3509
    int 0x21
    mov [old_off], bx
    mov [old_seg], es
    mov dx, key_isr
    mov ax, 0x2509
    int 0x21
    pop es
    pop dx
    pop bx
    pop ax
    ret

restore_keys:
    push ax
    push dx
    push ds
    mov dx, [old_off]
    mov ax, [old_seg]
    mov ds, ax
    mov ax, 0x2509
    int 0x21
    pop ds
    pop dx
    pop ax
    ret

; lane changes happen once per key press, not while held
read_keys:
    push ax
    push bx
    cmp byte [key_f], 0
    je rk_f_up
    cmp byte [f_held], 0
    jne rk_d
    mov byte [f_held], 1
    mov word [fuel], 100
    jmp rk_d
rk_f_up:
    mov byte [f_held], 0
rk_d:
    cmp byte [key_d], 0
    je rk_d_up
    cmp byte [d_held], 0
    jne rk_cheats_done
    mov byte [d_held], 1
    shr word [fuel], 1
    jmp rk_cheats_done
rk_d_up:
    mov byte [d_held], 0
rk_cheats_done:
    cmp byte [key_a], 0
    je rk_a_done
    mov word [distance], 0
rk_a_done:
    cmp byte [key_r], 0
    je rk_r_up
    cmp byte [r_held], 0
    jne rk_r_done
    mov byte [r_held], 1
    mov word [restart], 1
    mov word [quit], 1
    jmp rk_r_done
rk_r_up:
    mov byte [r_held], 0
rk_r_done:
    cmp byte [key_left], 0
    je rk_left_up
    cmp byte [left_held], 0
    jne rk_right
    mov byte [left_held], 1
    mov bx, [lane]
    cmp bx, 0
    jbe rk_right
    sub bx, 1
    mov [lane], bx
    jmp rk_right
rk_left_up:
    mov byte [left_held], 0
rk_right:
    cmp byte [key_right], 0
    je rk_right_up
    cmp byte [right_held], 0
    jne rk_down
    mov byte [right_held], 1
    mov bx, [lane]
    cmp bx, 2
    jae rk_down
    add bx, 1
    mov [lane], bx
    jmp rk_down
rk_right_up:
    mov byte [right_held], 0
rk_down:
    mov word [reversing], 0
    cmp byte [key_down], 0
    je rk_done
    cmp byte [key_up], 0
    jne rk_done
    cmp word [speed], 0
    jne rk_done
    cmp word [bounce], 0
    jne rk_done
    cmp word [distance], 0
    je rk_done
    mov word [reversing], 1
rk_done:
    pop bx
    pop ax
    ret

update_game:
    push ax
    push bx
    push cx

    mov ax, [speed]
    mov bx, 120
    mov cx, 2
    cmp byte [key_shift], 0
    je upd_check_ctrl
    mov bx, 240
    mov cx, 4
upd_check_ctrl:
    cmp byte [key_ctrl], 0
    je upd_cap_set
    mov bx, 360
    mov cx, 6
upd_cap_set:
    cmp byte [key_space], 0
    je upd_no_space
    cmp ax, 3
    ja upd_brake
    mov ax, 3
upd_brake:
    sub ax, 3
    cmp ax, 120
    jbe upd_store
    sub ax, 3
    jmp upd_store
upd_no_space:
    cmp ax, bx
    jbe upd_not_over
    sub ax, 4
    cmp ax, bx
    jae upd_store
    mov ax, bx
    jmp upd_store
upd_not_over:
    cmp byte [key_up], 0
    je upd_coast
    add ax, cx
    cmp ax, bx
    jbe upd_store
    mov ax, bx
    jmp upd_store
upd_coast:
    mov bx, [drag_count]
    add bx, 1
    cmp bx, 2
    jb upd_drag_save
    mov bx, 0
    cmp ax, 0
    je upd_drag_save
    sub ax, 1
upd_drag_save:
    mov [drag_count], bx
upd_store:
    mov [speed], ax

    mov ax, [lane]
    shl ax, 3
    mov bx, [lane_pos]
    cmp bx, ax
    je lane_pos_done
    jb lane_pos_up
    sub bx, 2
    jmp lane_pos_store
lane_pos_up:
    add bx, 2
lane_pos_store:
    mov [lane_pos], bx
lane_pos_done:

    cmp word [bounce], 0
    je dash_back_done
    mov bx, [dash_off]
    sub bx, 6
    and bx, 31
    mov [dash_off], bx
dash_back_done:

    cmp word [reversing], 0
    je dash_rev_done
    mov ax, [dash_off]
    mov bx, [rev_speed]
    shr bx, 2
    sub ax, bx
    and ax, 31
    mov [dash_off], ax
dash_rev_done:

    pop cx
    pop bx
    pop ax
    ret

; trees move with the road: forward by road_step, back while bouncing or reversing, wrap by 480
update_trees:
    push ax
    push bx
    push cx
    push si
    mov si, trees
    mov cx, 8
tr_loop:
    mov ax, [si+2]
    sub ax, [road_step]
    cmp word [bounce], 0
    je tr_no_bounce
    add ax, 6
tr_no_bounce:
    cmp word [reversing], 0
    je tr_no_rev
    mov bx, [rev_speed]
    shr bx, 2
    add ax, bx
tr_no_rev:
    cmp ax, 44
    jge tr_not_near
    add ax, 480
    jmp tr_store
tr_not_near:
    cmp ax, 524
    jl tr_store
    sub ax, 480
tr_store:
    mov [si+2], ax
    add si, 4
    loop tr_loop
    pop si
    pop cx
    pop bx
    pop ax
    ret

; SI = tree: a brown trunk and three green tiers, size from third (tree_s)
draw_tree:
    push ax
    push bx
    push cx
    push dx
    push di

    mov cx, [si+2]
    mov ax, 5200
    mov dx, 0
    div cx
    sub ax, 5
    cmp ax, 4
    jge dt_visible
    jmp dt_end
dt_visible:
    mov bx, ax
    add ax, 87
    mov [tree_bot], ax
    mov ax, bx
    shr ax, 1
    add ax, bx
    mov dx, bx
    shr dx, 3
    add ax, dx
    add ax, 8
    mov dx, 0
    mov cx, 3
    div cx
    mov [tree_s], ax
    mov dx, 0
    mov cx, 3
    div cx
    add ax, 1
    mov [tree_t], ax

    mov ax, [si]
    sub ax, [lane_pos]
    imul word [tree_s]
    mov cx, 4
    idiv cx
    add ax, 160
    mov [tree_x], ax

    mov dx, [tree_s]
    shr dx, 3
    add dx, 1
    mov ax, [tree_x]
    sub ax, dx
    mov cx, [tree_x]
    add cx, dx
    mov di, [tree_bot]
    mov bx, [tree_s]
    shr bx, 2
    add bx, 1
    mov [tree_bot], bx
    mov bx, di
    sub bx, [tree_bot]
    mov [tree_bot], bx
    mov dx, 62
    call fill_rows

    mov dx, [tree_s]
    shr dx, 1
    add dx, 1
    mov ax, [tree_x]
    sub ax, dx
    mov cx, [tree_x]
    add cx, dx
    mov di, [tree_bot]
    mov bx, di
    sub bx, [tree_t]
    mov dx, 60
    call fill_rows

    mov di, bx
    sub bx, [tree_t]
    mov dx, [tree_s]
    shr dx, 1
    mov ax, dx
    shr ax, 1
    sub dx, ax
    add dx, 1
    mov ax, [tree_x]
    sub ax, dx
    mov cx, [tree_x]
    add cx, dx
    mov dx, 61
    call fill_rows

    mov di, bx
    sub bx, [tree_t]
    mov dx, [tree_s]
    shr dx, 3
    add dx, 1
    mov ax, [tree_x]
    sub ax, dx
    mov cx, [tree_x]
    add cx, dx
    mov dx, 60
    call fill_rows
dt_end:
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

draw_trees:
    push cx
    push si
    mov si, trees
    mov cx, 8
draw_trees_loop:
    call draw_tree
    add si, 4
    loop draw_trees_loop
    pop si
    pop cx
    ret

; cars come closer (z gets smaller), a car near the bonnet in our lane is a crash
; when reversing they move away instead (z gets bigger) and no crash can happen
update_cars:
    push ax
    push bx
    push cx
    push si

    mov bx, 0
    mov ax, [dash_acc]
    add ax, [speed]
road_acc_more:
    cmp ax, 11
    jbe road_acc_stop
    sub ax, 12
    add bx, 1
    jmp road_acc_more
road_acc_stop:
    mov [dash_acc], ax
    mov [road_step], bx
    add bx, [dash_off]
    and bx, 31
    mov [dash_off], bx

    mov bx, 0
    mov ax, [car_acc]
    add ax, [speed]
car_acc_more:
    cmp ax, 19
    jbe car_acc_stop
    sub ax, 20
    add bx, 1
    jmp car_acc_more
car_acc_stop:
    mov [car_acc], ax
    mov si, cars
    mov cx, 3
car_move:
    cmp word [bounce], 0
    je car_not_bounce
    add word [si+2], 4
    jmp car_push
car_not_bounce:
    cmp word [reversing], 0
    je car_forward
    mov ax, [rev_speed]
    add ax, 1
    shr ax, 3
    add [si+2], ax
    jmp car_push
car_forward:
    sub [si+2], bx
car_push:
    cmp word [si+6], 0
    je car_wrap
    cmp word [si+6], 600
    jae car_wrap
    add word [si+6], 24
car_wrap:
    mov ax, [si+2]
    cmp ax, 44
    jge car_far_test
    add ax, 450
    mov [si+2], ax
    call new_lane
    jmp car_move_next
car_far_test:
    cmp ax, 494
    jl car_hit_test
    mov word [si+2], 493
    jmp car_move_next
car_hit_test:
    cmp word [reversing], 0
    jne car_move_next
    cmp word [bounce], 0
    jne car_move_next
    cmp word [si+6], 0
    jne car_move_next
    cmp ax, 60
    jl car_move_next
    cmp ax, 86
    jg car_move_next
    mov ax, [si]
    shl ax, 3
    sub ax, [lane_pos]
    cmp ax, 4
    jg car_move_next
    cmp ax, -4
    jl car_move_next
    mov word [speed], 0
    mov word [bounce], 7
    mov word [si+6], 8
    mov ax, [score]
    cmp ax, 50
    jae car_penalty
    mov ax, 50
car_penalty:
    sub ax, 50
    mov [score], ax
car_move_next:
    add si, 8
    sub cx, 1
    jz car_loop_done
    jmp car_move
car_loop_done:

    cmp word [bounce], 0
    je car_bounce_done
    sub word [bounce], 1
car_bounce_done:
    pop si
    pop cx
    pop bx
    pop ax
    ret

; distance (1 m per 80 speed units), then fuel and time through update_fuel_time
; score per metre: 1.5 up to speed 120, 2 up to 240, 3 above (counted in halves)
; reversing: distance goes down with rev_speed, the score stays
update_status:
    push ax
    push bx

    cmp word [reversing], 0
    je dist_forward
    mov ax, [rev_speed]
    add ax, ax
    add ax, [rev_speed]
    add [dist_acc], ax
    cmp word [dist_acc], 79
    jbe dist_forward
    sub word [dist_acc], 80
    cmp word [distance], 0
    je dist_forward
    sub word [distance], 1
dist_forward:
    mov ax, [dist_acc]
    add ax, [speed]
dist_more:
    cmp ax, 79
    jbe dist_stop
    sub ax, 80
    cmp word [distance], 1000
    jae dist_more
    add word [distance], 1
    mov bx, 3
    cmp word [speed], 120
    jbe score_add
    mov bx, 4
    cmp word [speed], 240
    jbe score_add
    mov bx, 6
score_add:
    add bx, [score_half]
    mov [score_half], bx
    shr bx, 1
    add [score], bx
    and word [score_half], 1
    jmp dist_more
dist_stop:
    mov [dist_acc], ax

    call update_fuel_time
    pop bx
    pop ax
    ret

; fuel (1 per 800 speed units, reversing counts as rev_speed), time (1 per 15 frames)
update_fuel_time:
    push ax
	push bx
	
	mov bx, 800
	cmp byte [key_up], 0
	jne fuel_full
	cmp word [reversing], 0
	jne fuel_full
	mov bx, 1600
fuel_full:	
    mov ax, [fuel_acc]
    add ax, [speed]
	
    cmp word [reversing], 0
    je fuel_more
    add ax, [rev_speed]
	add ax, [rev_speed]
	add ax, [rev_speed]
fuel_more:
	cmp ax, bx
	jb fuel_stop
	sub ax, bx
	cmp word [fuel], 0
	je fuel_more
	sub word [fuel], 1
	jmp fuel_more
fuel_stop:
    mov [fuel_acc], ax

    add word [time_count], 1
    cmp word [time_count], 15
    jb time_done
    mov word [time_count], 0
    cmp word [time_left], 0
    je time_done
    sub word [time_left], 1
time_done:
	pop bx
    pop ax
    ret

; result: 1 = level complete, 2 = time up, 3 = out of fuel, 4 = parked after a hit
check_end:
    cmp word [distance], 1000
    jb end_time
    mov word [result], 1
    mov word [quit], 1
    ret
end_time:
    cmp word [time_left], 0
    ja end_fuel
    mov word [result], 2
    mov word [quit], 1
    ret
end_fuel:
    cmp word [fuel], 0
    ja end_done
    mov word [result], 3
    mov word [quit], 1
end_done:
    ret

; box with the end-of-level message
draw_end_box:
    push ax
    push bx
    push dx
    push si

    push word 15
    push word 288
    push word 32
    push word 112
    push word 64
    call draw_rectangle
    push word 36
    push word 286
    push word 34
    push word 110
    push word 66
    call draw_rectangle

    mov dh, 9
    mov bl, 39
    cmp word [result], 4
    jne box_not_noob
    mov dl, 7
    mov si, s_noob1
    call print_at
    mov dh, 10
    mov dl, 11
    mov si, s_noob2
    jmp box_print
box_not_noob:
    cmp word [result], 1
    jne box_not_win
    mov dl, 13
    mov si, s_win
    jmp box_print
box_not_win:
    cmp word [result], 2
    jne box_no_fuel
    mov dl, 15
    mov si, s_timeup
    jmp box_print
box_no_fuel:
    mov dl, 14
    mov si, s_nofuel
box_print:
    call print_at
    mov dh, 11
    mov dl, 14
    mov bl, 15
    mov si, s_restart
    call print_at
    mov dh, 12
    mov dl, 13
    mov bl, 15
    mov si, s_exit
    call print_at

    pop si
    pop dx
    pop bx
    pop ax
    ret

; waits for R (sets restart) or SPACE (exit)
wait_choice:
wc_release:
    cmp byte [key_space], 0
    jne wc_release
    cmp byte [key_r], 0
    jne wc_release
wc_press:
    cmp byte [key_r], 0
    jne wc_restart
    cmp byte [key_space], 0
    je wc_press
wc_release2:
    cmp byte [key_space], 0
    jne wc_release2
    ret
wc_restart:
    mov word [restart], 1
wc_release3:
    cmp byte [key_r], 0
    jne wc_release3
    ret

reset_game:
    mov word [lane], 1
    mov word [speed], 0
    mov word [distance], 0
    mov word [score], 0
    mov word [fuel], 100
    mov word [time_left], 100
    mov word [drag_count], 0
    mov word [quit], 0
    mov word [result], 0
    mov word [restart], 0
    mov word [dash_acc], 0
    mov word [dash_off], 0
    mov word [pattern_pos], 0
    mov word [bounce], 0
    mov word [reversing], 0
    mov word [rev_speed], 0
    mov word [car_acc], 0
    mov word [lane_pos], 8
    mov word [dist_acc], 0
    mov word [fuel_acc], 0
    mov word [time_count], 0
    mov word [cars], 2
    mov word [cars+2], 250
    mov word [cars+6], 0
    mov word [cars+8], 0
    mov word [cars+10], 400
    mov word [cars+14], 0
    mov word [cars+16], 2
    mov word [cars+18], 100
    mov word [cars+22], 0
    mov word [score_half], 0
    mov word [level], 1
    mov word [trees+2], 80
    mov word [trees+6], 140
    mov word [trees+10], 200
    mov word [trees+14], 260
    mov word [trees+18], 320
    mov word [trees+22], 380
    mov word [trees+26], 440
    mov word [trees+30], 500
    mov word [road_step], 0
    ret

; box with the pause message
draw_pause_box:
    push ax
    push bx
    push dx
    push si

    push word 15
    push word 256
    push word 64
    push word 112
    push word 64
    call draw_rectangle
    push word 36
    push word 254
    push word 66
    push word 110
    push word 66
    call draw_rectangle

    mov dh, 9
    mov dl, 17
    mov bl, 39
    mov si, s_paused
    call print_at
    mov dh, 11
    mov dl, 14
    mov bl, 15
    mov si, s_resume
    call print_at
    mov dh, 12
    mov dl, 14
    mov bl, 15
    mov si, s_tomenu
    call print_at

    pop si
    pop dx
    pop bx
    pop ax
    ret

; P pauses the level, P again resumes, Esc leaves to the menu
check_pause:
    push ax
    cmp byte [key_p], 0
    je pause_exit
    call draw_pause_box
    call flip
pause_release:
    cmp byte [key_p], 0
    jne pause_release
pause_wait:
    cmp byte [key_esc], 0
    jne pause_quit
    cmp byte [key_p], 0
    je pause_wait
pause_release2:
    cmp byte [key_p], 0
    jne pause_release2
    cmp word [level], 2
    je pause_parking
    call draw_static
    jmp pause_exit
pause_parking:
    call draw_parking
    call flip
    jmp pause_exit
pause_quit:
    mov word [quit], 1
pause_exit:
    pop ax
    ret

; the whole highway level: returns when it ends (Esc, level complete, time up, out of fuel)
run_highway:
    call reset_game
    call draw_static

game_loop:
    call check_pause
    mov ah, 0
    int 0x1A
    mov [last_tick], dx
    call read_keys
    call update_rev_speed
    call update_game
    call update_cars
    call update_trees
    call update_status
    call check_end
    call draw_frame
    call flip
wait_tick:
    mov ah, 0
    int 0x1A
    cmp dx, [last_tick]
    je wait_tick
    cmp word [quit], 0
    je game_loop

    cmp word [restart], 0
    jne run_highway
    cmp word [result], 0
    je run_highway_end
    call draw_end_box
    call flip
    call wait_choice
    cmp word [restart], 0
    jne run_highway
run_highway_end:
    ret

; main menu: city street, the orange car, title and the two levels (all from the menu tables)
draw_menu:
    push ax
    push cx
    push si

    mov si, menu_table
    mov cx, 134
    call draw_table

    mov si, menu_rings
    mov cx, 6
menu_ring_loop:
    push word [si+8]
    push word [si+6]
    push word [si+4]
    push word [si+2]
    push word [si]
    call draw_ring
    add si, 10
    loop menu_ring_loop

    mov si, menu_texts
    mov cx, 17
menu_text_loop:
    mov ax, [si]
    mov [text_x], ax
    mov ax, [si+2]
    mov [text_y], ax
    mov ax, [si+4]
    mov [big_scale], ax
    mov ax, [si+6]
    mov [big_color], ax
    push si
    mov si, [si+8]
    call print_big
    pop si
    add si, 10
    loop menu_text_loop

    pop si
    pop cx
    pop ax
    ret

; 1 = Highway, 2 = Parking, Esc = leave the program
run_menu:
    call draw_menu
    call flip
menu_release:
    cmp byte [key_esc], 0
    jne menu_release
    cmp byte [key_one], 0
    jne menu_release
    cmp byte [key_two], 0
    jne menu_release
menu_wait:
    cmp byte [key_esc], 0
    jne menu_exit
    cmp byte [key_one], 0
    jne menu_one
    cmp byte [key_two], 0
    je menu_wait
    call run_parking
    jmp run_menu
menu_one:
    call run_highway
    jmp run_menu
menu_exit:
    ret

; push order: color, right, left, bottom, top (clipped to x 0-320 and y 0-165)
draw_rect_clip:
    push bp
    mov bp, sp
    push ax
    push bx
    push cx
    push dx
    mov ax, [bp+4]
    cmp ax, 0
    jge rc_top_ok
    mov ax, 0
rc_top_ok:
    mov bx, [bp+6]
    cmp bx, 165
    jle rc_bottom_ok
    mov bx, 165
rc_bottom_ok:
    cmp bx, ax
    jle rc_skip
    mov cx, [bp+8]
    cmp cx, 0
    jge rc_left_ok
    mov cx, 0
rc_left_ok:
    mov dx, [bp+10]
    cmp dx, 320
    jle rc_right_ok
    mov dx, 320
rc_right_ok:
    cmp dx, cx
    jle rc_skip
    push word [bp+12]
    push dx
    push cx
    push bx
    push ax
    call draw_rectangle
rc_skip:
    pop dx
    pop cx
    pop bx
    pop ax
    pop bp
    ret 10

; AX = x, BX = y in the scene layout -> AX, BX on the screen (perspective from park_dist, park_x)
; imul / idiv: signed multiply / divide, DX:AX = AX * operand, then AX = DX:AX / operand
map_point:
    push cx
    push dx
    sub ax, 160
    sub ax, [park_x]
    mov cx, 256
    imul cx
    idiv word [park_dist]
    add ax, 160
    push ax
    mov ax, bx
    sub ax, 80
    mov cx, 256
    imul cx
    idiv word [park_dist]
    add ax, 80
    mov bx, ax
    pop ax
    pop dx
    pop cx
    ret

; SI = record (left, top, right, bottom, color) -> map_rec with the corners on the screen
map_record:
    push ax
    push bx
    mov ax, [si]
    mov bx, [si+2]
    call map_point
    mov [map_rec], ax
    mov [map_rec+2], bx
    mov ax, [si+4]
    mov bx, [si+6]
    call map_point
    mov [map_rec+4], ax
    mov [map_rec+6], bx
    mov ax, [si+8]
    mov [map_rec+8], ax
    pop bx
    pop ax
    ret

; SI = table of scene rectangles, CX = count: each one mapped and clipped
draw_scene_table:
    push cx
    push si
scene_loop:
    call map_record
    push word [map_rec+8]
    push word [map_rec+4]
    push word [map_rec]
    push word [map_rec+6]
    push word [map_rec+2]
    call draw_rect_clip
    add si, 10
    loop scene_loop
    pop si
    pop cx
    ret

; SI = record (left, top, right, bottom, color): body, window, two tail lights
draw_park_car:
    push ax
    push bx
    push cx
    push dx
    push di

    push word [si+8]
    push word [si+4]
    push word [si]
    push word [si+6]
    push word [si+2]
    call draw_rect_clip

    mov bx, [si+4]
    sub bx, [si]
    mov dx, [si+6]
    sub dx, [si+2]
    mov cx, bx
    shr cx, 2

    push word 0
    mov ax, [si+4]
    sub ax, cx
    push ax
    mov ax, [si]
    add ax, cx
    push ax
    mov ax, dx
    shr ax, 1
    add ax, [si+2]
    add ax, 1
    push ax
    mov ax, [si+2]
    add ax, 2
    push ax
    call draw_rect_clip

    shr bx, 3
    add bx, 2
    mov di, 4
    cmp word [si+8], 42
    jne park_light_color
    mov di, 14
park_light_color:
    shr dx, 2
    add dx, 1
    mov ax, [si+6]
    sub ax, dx
    mov dx, ax

    push di
    mov ax, [si]
    add ax, 1
    add ax, bx
    push ax
    mov ax, [si]
    add ax, 1
    push ax
    mov ax, [si+6]
    sub ax, 1
    push ax
    push dx
    call draw_rect_clip

    push di
    mov ax, [si+4]
    sub ax, 1
    push ax
    sub ax, bx
    push ax
    mov ax, [si+6]
    sub ax, 1
    push ax
    push dx
    call draw_rect_clip

    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; the bay: road grey with borders (yellow, green when the car is in the right position) and the letter P
; layout rows 100 to 117, half width 40 + 3 * (row - 100) / 4; border width 512 / park_dist + 1
draw_bay:
    push ax
    push bx
    push cx
    push dx
    push si

    mov ax, 160
    mov bx, 100
    call map_point
    mov [bay_top], bx
    mov [bay_cx], ax
    mov ax, 160
    mov bx, 118
    call map_point
    mov [bay_bot], bx

    mov ax, 512
    mov dx, 0
    div word [park_dist]
    add ax, 1
    mov [bay_bw], ax
    mov word [bay_col], 14
    cmp word [bay_good], 0
    je bay_col_done
    mov word [bay_col], 38
bay_col_done:

    mov bx, [bay_top]
bay_row:
    cmp bx, [bay_bot]
    jge bay_rows_done
    cmp bx, 165
    jge bay_rows_done
    mov ax, bx
    sub ax, 80
    mul word [park_dist]
    mov cx, 256
    div cx
    sub ax, 20
    jge bay_half_ok
    mov ax, 0
bay_half_ok:
    mov [bay_ly], ax
    mov dx, ax
    add ax, dx
    add ax, dx
    shr ax, 2
    add ax, 40
    mov cx, 256
    mul cx
    div word [park_dist]
    mov [bay_half], ax

    mov dx, 35
    cmp word [bay_ly], 2
    jb bay_edge_row
    cmp word [bay_ly], 16
    jb bay_fill
bay_edge_row:
    mov dx, [bay_col]
bay_fill:
    mov ax, [bay_cx]
    sub ax, [bay_half]
    mov cx, [bay_cx]
    add cx, [bay_half]
    call span
    mov ax, [bay_cx]
    sub ax, [bay_half]
    mov cx, ax
    add cx, [bay_bw]
    mov dx, [bay_col]
    call span
    mov cx, [bay_cx]
    add cx, [bay_half]
    mov ax, cx
    sub ax, [bay_bw]
    mov dx, [bay_col]
    call span
    add bx, 1
    jmp bay_row
bay_rows_done:

    mov ax, 160
    mov bx, 110
    call map_point
    sub ax, 4
    sub bx, 4
    cmp bx, 156
    jg bay_no_p
    cmp ax, 0
    jl bay_no_p
    cmp ax, 310
    jg bay_no_p
    mov byte [text_color], 15
    mov [text_x], ax
    mov [text_y], bx
    mov si, s_p
    call print_text
    add ax, 1
    mov [text_x], ax
    mov [text_y], bx
    mov si, s_p
    call print_text
bay_no_p:
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; gives the 4 parked cars their colours, starting at a point in the list taken from the timer
shuffle_cars:
    push ax
    push bx
    push cx
    push dx
    push si

    mov ah, 0
    int 0x1A
    mov ax, dx
    mov dx, 0
    mov bx, 5
    div bx
    mov bx, dx
    mov si, park_cars
    mov cx, 4
shuffle_loop:
    mov al, [park_colors+bx]
    mov ah, 0
    mov [si+8], ax
    add si, 10
    add bx, 1
    cmp bx, 5
    jb shuffle_next
    mov bx, 0
shuffle_next:
    loop shuffle_loop

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; the whole parking screen, drawn once (static parts, then one frame)
draw_parking:
    push ax
    push bx
    push cx
    push dx
    push si

    call draw_static
    push word 33
    push word 320
    push word 0
    push word 80
    push word 60
    call draw_rectangle
    mov si, table_park_back
    mov cx, 105
    call draw_table

    push word 36
    push word 236
    push word 92
    push word 19
    push word 5
    call draw_rectangle
    push word 36
    push word 238
    push word 90
    push word 17
    push word 7
    call draw_rectangle
    mov dh, 1
    mov dl, 12
    mov bl, 15
    mov si, s_banner
    call print_at


    call draw_park_frame

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; the parts of the parking screen that change, drawn every frame
draw_park_frame:
    push ax
    push bx
    push cx
    push dx
    push si

    push word 35
    push word 320
    push word 0
    push word 165
    push word 80
    call draw_rectangle

    call draw_bay
    mov si, table_cones
    mov cx, 10
    call draw_scene_table

    mov si, park_cars
    mov cx, 4
park_car_loop:
    call map_record
    push si
    mov si, map_rec
    call draw_park_car
    pop si
    add si, 10
    loop park_car_loop

    call draw_sensor

    call draw_bonnet
    call draw_wheel_top
    call draw_wheel_spokes
    mov si, table_time
    mov cx, 5
    call draw_table
    call draw_time_fill
    call draw_speed
    call draw_fuel
    call draw_low_fuel
    push word 32
    push word 248
    push word 72
    push word 34
    push word 22
    call draw_rectangle
    cmp word [park_ready], 0
    je pf_no_prompt
    mov dh, 3
    mov dl, 10
    mov bl, 39
    mov si, s_enter
    call print_at
pf_no_prompt:
    push word 32
    push word 88
    push word 0
    push word 8
    push word 0
    call draw_rectangle
    mov dh, 0
    mov dl, 0
    mov bl, 39
    mov si, s_score
    call print_at
    mov ax, [score]
    mov cx, 1
    call number_to_text
    call print_text

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; parking level: Up / Space / Down (reverse at speed 0) / Left / Right, hits bounce back (-50), P pauses, ends with a message box
run_parking:
    mov word [level], 2
    mov word [quit], 0
    mov word [result], 0
    mov word [restart], 0
    mov word [speed], 0
    mov word [score], 100
    mov word [fuel], 100
    mov word [time_left], 100
    mov word [reversing], 0
    mov word [rev_speed], 0
    mov word [park_ready], 0
    mov word [bay_good], 0
    mov word [bounce], 0
    mov word [drag_count], 0
    mov word [fuel_acc], 0
    mov word [time_count], 0
    mov word [park_dist], 256
    mov word [park_x], 0
    mov word [park_acc], 0
    mov word [touched], 0
    mov word [hit_now], 0
    mov word [sensor_gap], 999
    call shuffle_cars
    call draw_parking
    call flip
parking_loop:
    call check_pause
    cmp word [quit], 0
    jne parking_end
    mov ah, 0
    int 0x1A
    mov [last_tick], dx
    call update_parking
    call check_collisions
    call update_fuel_time
    call check_park_end
    call draw_park_frame
    call flip
park_wait_tick:
    mov ah, 0
    int 0x1A
    cmp dx, [last_tick]
    je park_wait_tick
    jmp parking_loop
parking_end:
    cmp word [result], 0
    je parking_exit
    call draw_end_box
    call flip
    call wait_choice
    cmp word [restart], 0
    je parking_exit
    jmp run_parking
parking_exit:
    ret

; parking ends: time up, out of fuel, or stopped inside the bay and ENTER pressed
; right position: park_dist 78 to 100 (bumper near the back line of the bay) and park_x -16 to 16 (bay_good = 1, the bay borders turn green)
; ready to park: right position and speed 0, not reversing, no bounce (shows Press ENTER to park)
; clean park (touched = 0): level complete, score + time left; otherwise result 4
check_park_end:
    push ax
    cmp word [time_left], 0
    ja pe_fuel
    mov word [result], 2
    mov word [quit], 1
    jmp pe_done
pe_fuel:
    cmp word [fuel], 0
    ja pe_bay
    mov word [result], 3
    mov word [quit], 1
    jmp pe_done
pe_bay:
    mov word [park_ready], 0
    mov word [bay_good], 0
    cmp word [park_dist], 78
    jb pe_done
    cmp word [park_dist], 100
    ja pe_done
    cmp word [park_x], -16
    jl pe_done
    cmp word [park_x], 16
    jg pe_done
    mov word [bay_good], 1
    cmp word [speed], 0
    jne pe_done
    cmp word [reversing], 0
    jne pe_done
    cmp word [bounce], 0
    jne pe_done
    mov word [park_ready], 1
    cmp byte [key_enter], 0
    je pe_done
    mov word [quit], 1
    mov word [result], 4
    cmp word [touched], 0
    jne pe_done
    mov word [result], 1
    mov ax, [time_left]
    add [score], ax
pe_done:
    pop ax
    ret

; SI = obstacle (left, top, right, bottom in the layout)
; its front reaches the bumper at distance (bottom - 80) * 256 / 66, its back at (top - 80) * 256 / 66
; hit: we are between those distances and the bonnet (screen x 100-220) overlaps it
; sensor: keeps the smallest gap to an obstacle ahead that will be at screen x 60-260 when reached
check_obstacle:
    push ax
    push bx
    push cx
    push dx
    mov ax, [si+6]
    sub ax, 80
    mov cx, 256
    mul cx
    mov cx, 66
    div cx
    mov [obj_db], ax
    mov ax, [si+2]
    sub ax, 80
    mov cx, 256
    mul cx
    mov cx, 66
    div cx
    mov [obj_dt], ax

    mov ax, [park_dist]
    cmp ax, [obj_db]
    ja co_sensor
    cmp ax, [obj_dt]
    jbe co_sensor
    mov ax, [si]
    mov bx, [si+6]
    call map_point
    cmp ax, 220
    jge co_sensor
    mov ax, [si+4]
    mov bx, [si+6]
    call map_point
    cmp ax, 100
    jle co_sensor
    mov word [hit_now], 1
co_sensor:
    mov ax, [park_dist]
    cmp ax, [obj_db]
    jbe co_done
    sub ax, [obj_db]
    cmp ax, [sensor_gap]
    jae co_done
    mov cx, ax
    push word [park_dist]
    mov ax, [obj_db]
    mov [park_dist], ax
    mov ax, [si]
    mov bx, [si+6]
    call map_point
    mov dx, ax
    mov ax, [si+4]
    mov bx, [si+6]
    call map_point
    pop word [park_dist]
    cmp dx, 260
    jge co_done
    cmp ax, 60
    jle co_done
    mov [sensor_gap], cx
co_done:
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; hits and sensor gap for the 4 parked cars and both cones
; a hit: stop, undo this frame's move, bounce back, score - 50, remember it was touched
check_collisions:
    push ax
    push cx
    push si
    mov word [hit_now], 0
    mov word [sensor_gap], 999
    mov si, park_cars
    mov cx, 4
cc_cars:
    call check_obstacle
    add si, 10
    loop cc_cars
    mov si, cone_boxes
    mov cx, 2
cc_cones:
    call check_obstacle
    add si, 8
    loop cc_cones

    cmp word [hit_now], 0
    je cc_done
    cmp word [bounce], 0
    jne cc_done
    mov word [speed], 0
    mov word [reversing], 0
    mov word [bounce], 6
    mov word [touched], 1
    mov ax, [prev_dist]
    mov [park_dist], ax
    mov ax, [prev_x]
    mov [park_x], ax
    mov ax, [score]
    cmp ax, 50
    jae cc_penalty
    mov ax, 50
cc_penalty:
    sub ax, 50
    mov [score], ax
cc_done:
    pop si
    pop cx
    pop ax
    ret

; sensor bar: 8 segments at x 121 + 10 * i, y 130-135, lit = 8 - gap / 16 (none when nothing is ahead)
; text: SENSOR m.t m (gap * 10 / 32 tenths of a metre) or SENSOR -- m
draw_sensor:
    push ax
    push bx
    push cx
    push dx
    push si

    mov ax, [sensor_gap]
    shr ax, 4
    cmp ax, 8
    jb sensor_some
    mov ax, 8
sensor_some:
    mov bx, 8
    sub bx, ax
    mov [sensor_lit], bx
    mov si, 0
    mov ax, 121
sensor_seg:
    mov dx, 36
    cmp si, [sensor_lit]
    jae sensor_seg_draw
    mov dl, [sensor_colors+si]
    mov dh, 0
sensor_seg_draw:
    push dx
    mov cx, ax
    add cx, 8
    push cx
    push ax
    push word 135
    push word 130
    call draw_rectangle
    add ax, 10
    add si, 1
    cmp si, 8
    jb sensor_seg

    mov dh, 15
    mov dl, 14
    mov bl, 15
    mov si, s_sensor
    call print_at
    cmp word [sensor_gap], 999
    jne sensor_number
    mov si, s_none
    call print_text
    jmp sensor_unit
sensor_number:
    mov ax, [sensor_gap]
    mov cx, 10
    mul cx
    mov cx, 32
    div cx
    mov dx, 0
    mov cx, 10
    div cx
    push dx
    mov cx, 1
    call number_to_text
    call print_text
    mov si, s_dot
    call print_text
    pop ax
    mov cx, 1
    call number_to_text
    call print_text
sensor_unit:
    mov si, s_meter
    call print_text

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; speed (max 45), reverse only at speed 0, distance to the scene, sideways slide while moving
update_parking:
    push ax
    push bx
    mov ax, [park_dist]
    mov [prev_dist], ax
    mov ax, [park_x]
    mov [prev_x], ax
    cmp word [bounce], 0
    je pk_no_bounce
    mov word [speed], 0
    mov word [reversing], 0
    sub word [bounce], 1
    cmp word [park_dist], 597
    jae pk_bounce_end
    add word [park_dist], 3
pk_bounce_end:
    jmp pk_steer_done
pk_no_bounce:

    mov word [reversing], 0
    cmp byte [key_down], 0
    je pk_rev_done
    cmp byte [key_up], 0
    jne pk_rev_done
    cmp word [speed], 0
    jne pk_rev_done
    mov word [reversing], 1
pk_rev_done:
    call update_rev_speed

    mov ax, [speed]
    cmp byte [key_space], 0
    je pk_no_brake
    cmp ax, 3
    ja pk_brake
    mov ax, 3
pk_brake:
    sub ax, 3
    jmp pk_speed_store
pk_no_brake:
    cmp byte [key_up], 0
    je pk_coast
    add ax, 2
    cmp ax, 45
    jbe pk_speed_store
    mov ax, 45
    jmp pk_speed_store
pk_coast:
    mov bx, [drag_count]
    add bx, 1
    cmp bx, 2
    jb pk_drag_save
    mov bx, 0
    cmp ax, 0
    je pk_drag_save
    sub ax, 1
pk_drag_save:
    mov [drag_count], bx
pk_speed_store:
    mov [speed], ax

    mov ax, [park_acc]
    add ax, [speed]
    cmp word [reversing], 0
    je pk_move_more
    add ax, [rev_speed]
pk_move_more:
    cmp ax, 15
    jbe pk_move_done
    sub ax, 16
    cmp word [reversing], 0
    jne pk_move_back
    cmp word [park_dist], 40
    jbe pk_move_more
    sub word [park_dist], 1
    jmp pk_move_more
pk_move_back:
    cmp word [park_dist], 600
    jae pk_move_more
    add word [park_dist], 1
    jmp pk_move_more
pk_move_done:
    mov [park_acc], ax

    cmp word [speed], 0
    jne pk_steer
    cmp word [reversing], 0
    je pk_steer_done
pk_steer:
    cmp byte [key_left], 0
    je pk_not_left
    cmp word [park_x], -140
    jle pk_not_left
    sub word [park_x], 2
pk_not_left:
    cmp byte [key_right], 0
    je pk_steer_done
    cmp word [park_x], 140
    jge pk_steer_done
    add word [park_x], 2
pk_steer_done:
    pop bx
    pop ax
    ret

start:
    mov ax, 0x0013
    int 0x10
    call set_palette
    call get_font
    call get_font16
    call install_keys
    call run_menu

    call restore_keys
    mov ax, 0x0003
    int 0x10
    mov ax, 0x4c00
    int 0x21
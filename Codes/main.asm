; Dr. Driving Lite - Phase 1
; nasm -f bin phase1.asm -o phase1.com
[org 0x0100]

jmp start

dash_count dw 0
road_half  dw 0
text_x     dw 0
text_y     dw 0
text_color db 0
glyph_cols dw 0
font_seg   dw 0
font_off   dw 0
glyph_buf  db 0, 0, 0, 0, 0, 0, 0, 0
ro2        dw 0
ri2        dw 0

s_dist  db 'DIST 420/1000 m', 0
s_score db 'SCORE 4700', 0
s_time  db 'Time', 0
s_speed db '078', 0
s_kmh   db 'km/h', 0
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

table_cars:
    dw 114, 106, 138, 122, 40
    dw 118, 108, 134, 113, 0
    dw 115, 116, 119, 119, 4
    dw 133, 116, 137, 119, 4
    dw 171, 93, 181, 101, 41
    dw 173, 94, 179, 97, 0
    dw 171, 98, 173, 100, 4
    dw 179, 98, 181, 100, 4
    dw 194, 122, 230, 140, 42
    dw 200, 125, 224, 132, 0
    dw 195, 134, 201, 138, 14
    dw 223, 134, 229, 138, 14

table_ui:
    dw 0, 165, 320, 200, 36
    dw 10, 20, 12, 21, 0
    dw 9, 21, 13, 22, 0
    dw 8, 22, 14, 138, 0
    dw 9, 138, 13, 139, 0
    dw 10, 139, 12, 140, 0
    dw 8, 80, 14, 138, 37
    dw 9, 138, 13, 139, 37
    dw 10, 139, 12, 140, 37
    dw 96, 172, 156, 197, 15
    dw 97, 173, 155, 196, 0
    dw 172, 177, 233, 188, 15
    dw 173, 178, 232, 187, 0
    dw 173, 178, 203, 187, 38
    dw 262, 177, 292, 182, 0
    dw 308, 177, 320, 182, 0

bonnet_table:
    db 20, 34, 48, 59, 68, 76, 84, 90, 96, 102, 108, 113
    db 118, 123, 128, 132, 136, 141, 145, 149, 153, 156, 160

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

    mov ax, 0xA000
    mov es, ax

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
rect_col:
    mov [es:di], al
    add di, 1
    loop rect_col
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

; AX = left, CX = right, BX = y, DX = color
span:
    push ax
    push dx
    push cx
    push ax
    mov ax, bx
    add ax, 1
    push ax
    push bx
    call draw_rectangle
    pop ax
    ret

; SI = table, CX = number of rectangles
draw_table:
table_loop:
    push word [si+8]
    push word [si+4]
    push word [si]
    push word [si+6]
    push word [si+2]
    call draw_rectangle
    add si, 10
    loop table_loop
    ret

draw_road:
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov bx, 87
road_row:
    mov ax, bx
    sub ax, 87
    mov cx, ax
    shr cx, 1
    add cx, ax
    mov dx, ax
    shr dx, 3
    add cx, dx
    add cx, 8
    mov [road_half], cx
    mov si, 160
    sub si, cx
    mov di, 160
    add di, cx

    mov ax, si
    mov cx, di
    mov dx, 35
    call span

    mov dx, 15
    mov ax, si
    mov cx, si
    add cx, 3
    call span

    mov ax, di
    sub ax, 3
    mov cx, di
    call span

    mov ax, [dash_count]
    add ax, 1
    cmp ax, 15
    jbe dash_keep
    mov ax, 0
dash_keep:
    mov [dash_count], ax
    cmp ax, 7
    jbe dash_check
    jmp road_next
dash_check:
    mov ax, bx
    sub ax, 87
    cmp ax, 6
    jbe road_next
    mov ax, [road_half]
    mov dx, 0
    mov cx, 3
    div cx
    mov si, 160
    sub si, ax
    mov di, 160
    add di, ax
    mov dx, 15
    mov ax, si
    mov cx, si
    add cx, 2
    call span
    mov ax, di
    mov cx, di
    add cx, 2
    call span
road_next:
    add bx, 1
    cmp bx, 164
    jbe road_row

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
    mov cx, 23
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

; push order: color, r_inner, r_outer, cy, cx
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

    mov ax, 0xA000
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
    mov cx, 11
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

; DH = row, DL = column, BL = color, SI = text
print_at:
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push bp
    push es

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

    mov ax, 0x1130
    mov bh, 3
    int 0x10
    mov [font_seg], es
    mov [font_off], bp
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
    mov ax, 0xA000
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
    pop bp
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; text_x, text_y, text_color set by caller, SI = small text (F=0 U=1 E=2 L=3, 9 = end)
print_small:
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push es

    mov ax, 0xA000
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

start:
    mov ax, 0x0013
    int 0x10
    call set_palette

    mov si, table_bg
    mov cx, 2
    call draw_table

    call draw_road

    mov si, table_cars
    mov cx, 12
    call draw_table

    call draw_bonnet

    mov si, table_ui
    mov cx, 16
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

    mov dh, 0
    mov dl, 4
    mov bl, 15
    mov si, s_dist
    call print_at
    mov dh, 1
    mov dl, 4
    mov bl, 39
    mov si, s_score
    call print_at
    mov dh, 1
    mov dl, 0
    mov bl, 15
    mov si, s_time
    call print_at
    mov dh, 22
    mov dl, 14
    mov bl, 39
    mov si, s_speed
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

    mov ah, 0
    int 0x16

    mov ax, 0x0003
    int 0x10
    mov ax, 0x4c00
    int 0x21
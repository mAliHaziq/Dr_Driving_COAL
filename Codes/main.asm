[org 0x0100]

jmp start

; Arguments (pushed in this order): color, right, left, bottom, top
; [bp+4]=top  [bp+6]=bottom  [bp+8]=left  [bp+10]=right  [bp+12]=color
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
    mov es, ax              ; ES -> video memory

    mov bx, [bp+6]
    sub bx, [bp+4]          ; bx = rows = bottom - top

    mov dx, [bp+10]
    sub dx, [bp+8]          ; dx = width = right - left

    cmp dx, 0               ; nothing to draw
    jbe exit

    mov ax, [bp+4]          ; ax = top
    mov cx, 320
    push dx                 ; mul clobbers DX, so save width
    mul cx                  ; ax = top * 320
    pop dx
    add ax, [bp+8]          ; + left
    mov di, ax              ; di = top-left pixel offset

    mov al, [bp+12]         ; al = color

draw_row:
    cmp bx, 0
    jbe exit
    mov cx, dx              ; reload width for every row
draw_column:
    mov [es:di], al         ; one byte = one pixel
    inc di
    loop draw_column
    add di, 320
    sub di, dx              ; di += 320 - width (start of next row)
    dec bx
    jmp draw_row

exit:
    pop es
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    pop bp
    ret 10                  ; 5 arguments x 2 bytes

start:
    mov ax, 0x0013
    int 0x10

    push word 01  ; color (red)
    push word 320 ; right
    push word 0   ; left
    push word 80  ; bottom
    push word 0   ; top
    call draw_rectangle

    mov ah, 0
    int 0x16                ; wait for a key

    mov ax, 0x0003
    int 0x10

    mov ax, 0x4c00
    int 0x21
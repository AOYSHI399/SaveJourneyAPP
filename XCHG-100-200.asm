.model small
.stack 100h
.code
main proc

    mov al, 80
    mov bl, 100

    xchg al, bl        ; Swap

    ; Print AL
    mov ah, 0
    call PRINT_NUM

    ; Print space
    mov dl, ' '
    mov ah, 02h
    int 21h

    ; Print BL
    mov al, bl
    mov ah, 0
    call PRINT_NUM

    mov ah, 4Ch
    int 21h


; -----------------------
; PRINT NUMBER (SAFE)
; -----------------------
PRINT_NUM proc
    push ax
    push bx
    push cx
    push dx

    mov cx, 0
    mov bx, 10

DIVIDE:
    mov dx, 0
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne DIVIDE

PRINT:
    pop dx
    add dl, 30h
    mov ah, 02h
    int 21h
    loop PRINT

    pop dx
    pop cx
    pop bx
    pop ax
    ret
PRINT_NUM endp

main endp
end main
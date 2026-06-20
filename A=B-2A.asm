.model small
.stack 100h
.code
main proc

    mov al, 20       ; A
    mov bl, 100       ; B

    mov cl, al       ; Save A
    shl cl, 1        ; CL = 2*A

    mov al, bl       ; AL = B
    sub al, cl       ; AL = B - 2*A

    mov ah, 0        ; Clear AH for division
    call PRINT_NUM   ; Print result

    mov ah, 4Ch
    int 21h


; -----------------------
; PRINT NUMBER (0–255)
; -----------------------
PRINT_NUM proc
    push ax
    push bx
    push cx
    push dx

    mov bx, 10
    mov cx, 0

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
.model small
.stack 100h
.code

main proc
    mov al, 10
    mov bl, 8

    mul bl

    mov bx, 10
    mov cx, 0

EXTRACT_DIGITS:
    mov dx, 0
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne EXTRACT_DIGITS

PRINT_DIGITS:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop PRINT_DIGITS

    mov ah, 4Ch
    int 21h

main endp
end main
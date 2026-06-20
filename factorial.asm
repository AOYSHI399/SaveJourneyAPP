.model small
.stack 100h
.code

main proc
    mov cx, 5
    mov ax, 1
    mov bx, 1

FACTORIAL_LOOP:
    imul bx
    inc bx
    cmp bx, cx
    jle FACTORIAL_LOOP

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
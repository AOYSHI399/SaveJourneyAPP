.model small
.stack 100h
.code
main proc
    mov ax, 7
    mov bx, 5

    cmp ax, bx
    jge AX_MAX
    mov ax, bx       ; BX is greater

AX_MAX:
    ; AX now contains the maximum
        ; just to display (optional)
    mov dl, al
    add dl, '0'
    mov ah, 2
    int 21h
    mov ah, 4Ch
    int 21h
main endp
end main
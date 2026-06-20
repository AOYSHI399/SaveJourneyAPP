.model small
.stack 100h
.data
.code
main proc
    mov ax, @data
    mov ds, ax

    mov cx, 10      ; loop 20 times
    mov bx, 1       ; start from 1

PRINT_LOOP:
    mov ax, bx

    ; --- print number ---
    mov dl, al
    add dl, '0'
    mov ah, 2
    int 21h

    ; space print
    mov dl, ' '
    mov ah, 2
    int 21h

    inc bx
    loop PRINT_LOOP

    mov ah, 4Ch
    int 21h
main endp
end main
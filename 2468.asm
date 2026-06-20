.model small
.stack 100h
.data
.code
main proc
    mov ax, @data
    mov ds, ax

    mov cx, 5      ; 5টা number (1,3,5,7,9)
    mov bx, 2      ; start from 1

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

    add bx, 2      ; +2 করে next odd number
    loop PRINT_LOOP

    mov ah, 4Ch
    int 21h
main endp
end main
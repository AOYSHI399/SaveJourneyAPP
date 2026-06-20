.model small
.stack 100h
.code
main proc

    mov al, 10
    mov bl, 4

    sub al, bl       ; AL = AL - BL

    add al, 30h      ; Convert to ASCII
    mov dl, al

    mov ah, 02h
    int 21h

    mov ah, 4Ch
    int 21h

main endp
end main
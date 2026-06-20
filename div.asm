.model small
.stack 100h
.code
main proc

    mov al, 19
    mov bl, 2

    div bl           ; AL = AL / BL

    add al, 30h
    mov dl, al

    mov ah, 02h
    int 21h

    mov ah, 4Ch
    int 21h

main endp
end main
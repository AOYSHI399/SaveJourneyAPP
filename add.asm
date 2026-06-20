.model small
.stack 100h
.code
main proc

    mov al, 5        ; First number
    mov bl, 3        ; Second number

    add al, bl       ; AL = AL + BL

    add al, 30h      ; Convert to ASCII
    mov dl, al

    mov ah, 2
    int 21h          ; Display result

    mov ah, 4Ch
    int 21h

main endp
end main
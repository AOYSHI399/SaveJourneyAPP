.model small
.stack 100h
.code
main proc

    mov al, 1     ; First number
    mov bl, 2      ; Second number

    xchg al, bl    ; Swap AL and BL

    ; Print AL
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h

    ; Print space
    mov dl, ' '
    mov ah, 02h
    int 21h

    ; Print BL
    add bl, 30h
    mov dl, bl
    mov ah, 02h
    int 21h

    mov ah, 4Ch
    int 21h

main endp
end main
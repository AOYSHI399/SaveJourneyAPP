.model small
.stack 100h
.code
main proc

    mov al, 4
    mov bl, 30

    mov cl, al
    shl cl, 1

    mov al, bl
    sub al, cl       ; AL = result (22)

    mov ah, 0
    mov bl, 10
    div bl           ; AL = tens, AH = ones

    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h          ; print tens

    mov al, ah
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h          ; print ones

    mov ah, 4Ch
    int 21h

main endp
end main
.model small
.stack 100h
.code

main proc
    mov ax, @data
    mov ds, ax

    mov cx, 20
    mov ax, 1

L1:
    cmp ax, 10
    jl ONE

    ; two digit print
    mov bl, 10
    xor dx, dx
    div bl

    ; tens
    mov dl, al
    add dl, '0'
    mov ah, 2
    int 21h

    ; ones
    mov dl, ah
    add dl, '0'
    int 21h
    jmp SPACE

ONE:
    mov dl, al
    add dl, '0'
    mov ah, 2
    int 21h

SPACE:
    mov dl, ' '
    mov ah, 2
    int 21h

    inc ax
    loop L1

    mov ah, 4Ch
    int 21h

main endp
end main
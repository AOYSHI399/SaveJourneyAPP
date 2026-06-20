.model small
.stack 100h
.code
main proc

    mov cx, 5
    mov al, 1

next:

    push ax        ; save AL

    mov dl, al
    add dl, 30h
    mov ah, 2
    int 21h

    mov dl, ' '
    mov ah, 2
    int 21h

    pop ax         ; restore AL

    add al, 2
    loop next

    mov ah, 4Ch
    int 21h

main endp
end main
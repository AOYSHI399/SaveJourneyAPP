.model small
.stack 100h
.code
main proc

    mov cx, 5       ; Number of even numbers to print
    mov al, 2       ; Start with first even number

next:

    push ax         ; save AL

    mov dl, al
    add dl, '0'     ; convert to ASCII
    mov ah, 2
    int 21h

    mov dl, ' '     ; print space
    mov ah, 2
    int 21h

    pop ax          ; restore AL

    add al, 2       ; next even number
    loop next

    mov ah, 4Ch
    int 21h

main endp
end main
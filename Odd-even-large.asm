.model small
.stack 100h
.code
main proc

    mov ax, 1000    ; 👉 এখানে number change করবে

    and ax, 1        ; Check LSB
    cmp ax, 0
    je EVEN

ODD:
    mov dl, 'O'
    jmp DISPLAY

EVEN:
    mov dl, 'E'

DISPLAY:
    mov ah, 02h
    int 21h

    mov ah, 4Ch
    int 21h

main endp
end main
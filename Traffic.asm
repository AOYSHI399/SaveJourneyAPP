.model small
.stack 100h
.code
main proc

    mov ax, 3      ; example code

    cmp ax, 1
    je RED
    cmp ax, 2
    je YELLOW
    cmp ax, 3
    je GREEN
    jmp UNKNOWN

RED:
    mov bl, 'R'
    jmp PRINT
YELLOW:
    mov bl, 'Y'
    jmp PRINT
GREEN:
    mov bl, 'G'
    jmp PRINT
UNKNOWN:
    mov bl, 'X'

PRINT:
    mov dl, bl
    mov ah, 2
    int 21h

    mov ah, 4Ch
    int 21h
main endp
end main
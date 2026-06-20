.model small
.stack 100h
.code
main proc

    mov ax, 19      ; example age

    cmp ax, 13
    jl CHILD
    cmp ax, 20
    jl TEEN
    cmp ax, 60
    jl ADULT
    jmp SENIOR

CHILD:
    mov bl, 'C'
    jmp PRINT
TEEN:
    mov bl, 'T'
    jmp PRINT
ADULT:
    mov bl, 'A'
    jmp PRINT
SENIOR:
    mov bl, 'S'

PRINT:
    mov dl, bl
    mov ah, 2
    int 21h

    mov ah, 4Ch
    int 21h
main endp
end main
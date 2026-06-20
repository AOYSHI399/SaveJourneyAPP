.model small
.stack 100h
.code
main proc
    mov al, 0      ; example number

    cmp al, 0
    je ZERO
    jl NEG
    ; positive
    mov dl, 'P'
    jmp PRINT

NEG:
    mov dl, 'N'
    jmp PRINT

ZERO:
    mov dl, 'Z'

PRINT:
    mov ah, 2
    int 21h
    mov ah, 4Ch
    int 21h
main endp
end main
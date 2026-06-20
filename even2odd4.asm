.model small
.stack 100h
.code
main proc

    mov ax, 8        ; example number to check

    and ax, 1        ; check last bit using AND
    jz EVEN          ; if result = 0, number is even

    ; number is odd
    mov bx, 4
    jmp PRINT_RESULT

EVEN:
    mov bx, 2        ; number is even

PRINT_RESULT:
    mov dl, bl
    add dl, '0'      ; convert to ASCII
    mov ah, 2
    int 21h

    mov ah, 4Ch
    int 21h

main endp
end main
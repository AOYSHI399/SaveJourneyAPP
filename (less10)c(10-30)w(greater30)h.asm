.model small
.stack 100h
.code
main proc

    mov ax, 11   ; example temperature, change to test
    ; categorize temperature

    cmp ax, 10
    jl COLD         ; if AX < 10, jump to COLD

    cmp ax, 30
    jle WARM        ; if AX <= 30, jump to WARM

    ; AX > 30
    mov bl, 'H'
    jmp PRINT_CHAR

COLD:
    mov bl, 'C'
    jmp PRINT_CHAR

WARM:
    mov bl, 'W'

PRINT_CHAR:
    mov dl, bl
    mov ah, 2       ; DOS print character
    int 21h

    ; exit program
    mov ah, 4Ch
    int 21h

main endp
end main

.model small
.stack 100h
.code
main proc

    mov ax, 7      ; example number to check (change this to test)

    cmp ax, 5
    jl LESS_THAN_5   ; jump if AX < 5

    cmp ax, 8
    jle BETWEEN_6_8  ; jump if 5 ≤ AX ≤ 8

    ; AX > 8
    mov bx, 3
    jmp DONE

LESS_THAN_5:
    mov bx, 1
    jmp DONE

BETWEEN_6_8:
    mov bx, 2

DONE:
    ; print BX (single-digit number)
    mov dl, bl
    add dl, '0'     ; convert number to ASCII
    mov ah, 2
    int 21h

    ; exit program
    mov ah, 4Ch
    int 21h

main endp
end main
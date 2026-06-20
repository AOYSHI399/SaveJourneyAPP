.model small
.stack 100h
.code
main proc

    mov ax, 85      ; example marks

    cmp ax, 90
    jge GRADE_A
    cmp ax, 80
    jge GRADE_B
    cmp ax, 70
    jge GRADE_C
    cmp ax, 60
    jge GRADE_D
    jmp GRADE_F

GRADE_A:
    mov bl, 'A'
    jmp PRINT
GRADE_B:
    mov bl, 'B'
    jmp PRINT
GRADE_C:
    mov bl, 'C'
    jmp PRINT
GRADE_D:
    mov bl, 'D'
    jmp PRINT
GRADE_F:
    mov bl, 'F'

PRINT:
    mov dl, bl
    mov ah, 2
    int 21h

    mov ah, 4Ch
    int 21h
main endp
end main
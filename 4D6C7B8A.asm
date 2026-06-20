.model small
.stack 100h
.code
main proc

    mov ax, 4     ; example mark (change to test: 4–9)
    
    cmp ax, 4
    je GRADE_D
    cmp ax, 6
    je GRADE_C
    cmp ax, 7
    je GRADE_B
    cmp ax, 8
    je GRADE_A
    ; optional: for marks not listed
    jmp DONE

GRADE_D:
    mov dl, 'D'
    jmp PRINT

GRADE_C:
    mov dl, 'C'
    jmp PRINT

GRADE_B:
    mov dl, 'B'
    jmp PRINT

GRADE_A:
    mov dl, 'A'

PRINT:
    mov ah, 2       ; DOS print character
    int 21h

DONE:
    mov ah, 4Ch     ; exit program
    int 21h

main endp
end main
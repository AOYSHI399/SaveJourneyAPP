.MODEL SMALL
.STACK 100H

.DATA
    array DW 10, 20, 30, 40, 50
    msg   DB 'Sum = $'

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    ; ---- Sum Calculate ----
    MOV CX, 5
    MOV SI, 0
    MOV BX, 0        ; BX = sum

ADD_LOOP:
    ADD BX, array[SI]
    ADD SI, 2
    LOOP ADD_LOOP

    ; ---- Print "Sum = " ----
    MOV DX, OFFSET msg
    MOV AH, 09H
    INT 21H

    ; ---- BX = 150, Print as Decimal ----
    MOV AX, BX       ; AX = 150
    MOV BX, 10       ; divisor = 10
    MOV CX, 0        ; digit counter

EXTRACT_DIGITS:
    MOV DX, 0
    DIV BX           ; AX = AX/10, DX = remainder
    PUSH DX          ; push digit onto stack
    INC CX           ; count++
    CMP AX, 0
    JNE EXTRACT_DIGITS  ; repeat until AX = 0

PRINT_DIGITS:
    POP DX
    ADD DL, '0'      ; convert to ASCII
    MOV AH, 02H
    INT 21H
    LOOP PRINT_DIGITS   ; print all digits

    ; ---- Exit ----
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
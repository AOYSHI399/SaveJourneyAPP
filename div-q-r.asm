.model small
.stack 100h
.code

main proc
    mov ax, 0        ; Clear AX
    mov al, 5        ; Dividend
    mov bl, 3        ; Divisor

    div bl           ; AL = Quotient, AH = Remainder

    ; Save remainder before AH gets overwritten
    mov cl, ah       ; CL = Remainder (save it here)

    ; ---- Print Quotient ----
    mov dl, al
    add dl, 30h
    mov ah, 02h
    int 21h

    ; ---- Print Space ----
    mov dl, ' '
    mov ah, 02h
    int 21h

    ; ---- Print Remainder ----
    mov dl, cl       ; Restore remainder from CL
    add dl, 30h
    mov ah, 02h
    int 21h

    ; ---- Exit ----
    mov ah, 4Ch
    int 21h

main endp
end main
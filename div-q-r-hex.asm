.model small
.stack 100h
.code
main proc

    mov ax, 0
    mov al, 8      ; Dividend
    mov bl, 3        ; Divisor

    div bl           ; AL = Quotient, AH = Remainder

    ; Save values
    mov bh, al       ; BH = Quotient
    mov bl, ah       ; BL = Remainder

    ; ---- Print Quotient in HEX ----
    mov al, bh
    call PRINT_HEX_BYTE

    ; Print space
    mov dl, ' '
    mov ah, 02h
    int 21h

    ; ---- Print Remainder in HEX ----
    mov al, bl
    call PRINT_HEX_BYTE

    mov ah, 4Ch
    int 21h


; -------------------------
; PRINT 1 BYTE IN HEX
; -------------------------
PRINT_HEX_BYTE proc

    push ax

    ; Print High Nibble
    mov ah, al
    and ah, 0F0h
    shr ah, 4
    mov al, ah
    call PRINT_HEX_DIGIT

    pop ax

    ; Print Low Nibble
    and al, 0Fh
    call PRINT_HEX_DIGIT

    ret
PRINT_HEX_BYTE endp


; -------------------------
; PRINT SINGLE HEX DIGIT
; -------------------------
PRINT_HEX_DIGIT proc

    cmp al, 9
    jbe DIGIT

    add al, 7        ; Adjust for A–F

DIGIT:
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h
    ret

PRINT_HEX_DIGIT endp

main endp
end main
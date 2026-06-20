.model small
.stack 100h
.code
main proc

    mov al, 3        ; First number
    mov bl, 4        ; Second number

    mul bl           ; AX = AL × BL

    mov bl, al       ; Save result in BL

    ; ---- Print High Nibble ----
    mov al, bl
    and al, 0F0h     ; Get upper 4 bits
    shr al, 4        ; Shift right 4 times
    call PRINT_HEX

    ; ---- Print Low Nibble ----
    mov al, bl
    and al, 0Fh      ; Get lower 4 bits
    call PRINT_HEX

    mov ah, 4Ch
    int 21h

; ------------------------
; HEX Printing Procedure
; ------------------------
PRINT_HEX proc
    cmp al, 9
    jbe DIGIT

    add al, 7        ; For A–F adjustment

DIGIT:
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h
    ret
PRINT_HEX endp

main endp
end main
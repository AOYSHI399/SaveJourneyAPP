.model small
.stack 100h
.code
main proc

    mov al, '1'      ; 🔁 Change input here (0–9)

    sub al, 30h      ; Convert ASCII to numeric

    and al, 1        ; Check LSB (Even/Odd)
    cmp al, 0
    je EVEN

ODD:
    mov dl, 'O'      ; O = Odd
    jmp DISPLAY

EVEN:
    mov dl, 'E'      ; E = Even

DISPLAY:
    mov ah, 02h
    int 21h

    mov ah, 4Ch
    int 21h

main endp
end main
.model small
.stack 100h
.code
main proc

    mov al, 1    ; example number to check
                    ; change this to test other values
    cmp al, 0
    jle SKIP        ; jump if AL <= 0

    mov bl, 2       ; AL is positive, store 2 in BL

    ; print BL
    mov dl, bl
    add dl, '0'     ; convert number to ASCII
    mov ah, 2
    int 21h

SKIP:
    ; exit program
    mov ah, 4Ch
    int 21h

main endp
end main
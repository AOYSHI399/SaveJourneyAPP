.model small
.stack 100h
.code

main proc

    ; Take input (+ or -)
    mov ah,1
    int 21h

    cmp al,'-'        ; check for negative
    je DESC

; -------- ASCENDING --------
    mov cx,9
    mov al,1

ASC:
    mov dl,al
    add dl,30h        ; convert to ASCII (ONLY ONCE)
    mov ah,2
    int 21h

    mov dl,' '
    mov ah,2
    int 21h

    inc al
    loop ASC
    jmp EXIT

; -------- DESCENDING --------
DESC:
    mov cx,9
    mov al,9

DES:
    mov dl,al
    add dl,30h        ; convert to ASCII (ONLY ONCE)
    mov ah,2
    int 21h

    mov dl,' '
    mov ah,2
    int 21h

    dec al
    loop DES

EXIT:
    mov ah,4ch
    int 21h

main endp
end main
.model small
.stack 100h
.code
main proc

    mov al, 'M'      
    mov bl, 'E'      

    cmp al, bl
    jbe FIRST        

    mov dl, bl       
    jmp DISPLAY

FIRST:
    mov dl, al       

DISPLAY:
    mov ah, 2
    int 21h          

    mov ah, 4Ch      
    int 21h

main endp
end main
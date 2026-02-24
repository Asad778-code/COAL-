.model small
.stack 100h
.data
    msg db 'Result: $'
.code
main:
    mov ax, @data
    mov ds, ax

    mov al, 5      ; First number
    mov bl, 3      ; Second number
    add al, bl     ; AL = AL + BL

    add al, 30h    ; Convert to ASCII

    mov dx, offset msg
    mov ah, 09h
    int 21h

    mov dl, al
    mov ah, 02h
    int 21h

    mov ah, 4Ch
    int 21h
end main

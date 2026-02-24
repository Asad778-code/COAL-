.model small
.stack 100h
.data
    msg1 db 'Enter a number (0-255): $'
    msg2 db 0Dh,0Ah,'Binary: $'
.code
main:
    mov ax, @data
    mov ds, ax

    ; Print message
    mov dx, offset msg1
    mov ah, 09h
    int 21h

    ; Input number
    mov ah, 01h
    int 21h
    sub al, 30h        ; Convert ASCII to number
    mov bl, al         ; Store number in BL

    ; Print Binary message
    mov dx, offset msg2
    mov ah, 09h
    int 21h

    mov cx, 8          ; 8 bits
print_loop:
    shl bl, 1          ; Shift left
    jc print_one       ; If carry = 1

    mov dl, '0'
    mov ah, 02h
    int 21h
    jmp next

print_one:
    mov dl, '1'
    mov ah, 02h
    int 21h

next:
    loop print_loop

    mov ah, 4Ch
    int 21h
end main

.model small
.stack 100h

.data
    menu db 13,10,"==== STACK BASED CALCULATOR ====",13,10
         db "1. Addition",13,10
         db "2. Subtraction",13,10
         db "3. Multiplication",13,10
         db "4. Exit",13,10
         db "Enter choice: $"

    msg1 db 13,10,"Enter first number (0-9): $"
    msg2 db 13,10,"Enter second number (0-9): $"
    resultMsg db 13,10,"Result: $"

.code
main proc
    mov ax, @data
    mov ds, ax

start:
    ; Display menu
    lea dx, menu
    mov ah, 09h
    int 21h

    ; Get choice
    mov ah, 01h
    int 21h
    sub al, '0'

    cmp al, 1
    je addition
    cmp al, 2
    je subtraction
    cmp al, 3
    je multiplication
    cmp al, 4
    je exit

    jmp start

; ---------- ADDITION ----------
addition:
    call get_inputs
    call add_proc
    call display_result
    jmp start

; ---------- SUBTRACTION ----------
subtraction:
    call get_inputs
    call sub_proc
    call display_result
    jmp start

; ---------- MULTIPLICATION ----------
multiplication:
    call get_inputs
    call mul_proc
    call display_result
    jmp start

; ---------- INPUT PROCEDURE ----------
get_inputs proc
    ; First number
    lea dx, msg1
    mov ah, 09h
    int 21h
    mov ah, 01h
    int 21h
    sub al, '0'
    mov ah, 0
    push ax

    ; Second number
    lea dx, msg2
    mov ah, 09h
    int 21h
    mov ah, 01h
    int 21h
    sub al, '0'
    mov ah, 0
    push ax

    ret
get_inputs endp

; ---------- ADD PROCEDURE ----------
add_proc proc
    pop bx
    pop ax
    add ax, bx
    push ax
    ret
add_proc endp

; ---------- SUB PROCEDURE ----------
sub_proc proc
    pop bx
    pop ax
    sub ax, bx
    push ax
    ret
sub_proc endp

; ---------- MUL PROCEDURE ----------
mul_proc proc
    pop bx
    pop ax
    mul bx        ; AX = AX * BX
    push ax
    ret
mul_proc endp

; ---------- DISPLAY RESULT ----------
display_result proc
    lea dx, resultMsg
    mov ah, 09h
    int 21h

    pop ax
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

    ret
display_result endp

; ---------- EXIT ----------
exit:
    mov ah, 4Ch
    int 21h

main endp
end main
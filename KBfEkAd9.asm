; x86 Assembly program to calculate sum using registers
; This program adds two numbers and stores the result

section .data
    num1 dd 10      ; First number
    num2 dd 25      ; Second number
    result dd 0     ; Variable to store the sum

section .text
    global _start

_start:
    ; Load first number into EAX register
    mov eax, [num1]
    
    ; Load second number into EBX register
    mov ebx, [num2]
    
    ; Add EAX and EBX, result stored in EAX
    add eax, ebx
    
    ; Store the sum (in EAX) to result variable
    mov [result], eax
    
    ; Exit program (Linux syscall)
    mov eax, 1      ; sys_exit
    xor ebx, ebx    ; return code 0
    int 0x80

; x86 Assembly program to calculate sum using registers
; Calculates: 15 + 27 = 42

section .data
    result dd 0          ; Variable to store the sum

section .text
    global _start

_start:
    ; Load values into registers
    mov eax, 15          ; First number in EAX register
    mov ebx, 27          ; Second number in EBX register
    
    ; Calculate sum using registers
    add eax, ebx         ; EAX = EAX + EBX (15 + 27 = 42)
    
    ; Save result to memory
    mov [result], eax    ; Store the sum in result variable
    
    ; Exit program (Linux syscall)
    mov eax, 1           ; sys_exit
    xor ebx, ebx         ; return 0
    int 0x80

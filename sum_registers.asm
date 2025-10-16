; x86 Assembly program to calculate sum using registers
; This program adds several values using different registers and stores the result

section .data
    ; Define some values to add
    val1 dd 10
    val2 dd 20
    val3 dd 30
    val4 dd 40
    result_msg db "The sum is: ", 0
    newline db 10, 0

section .text
    global _start

_start:
    ; Load values into registers
    mov eax, [val1]    ; Load first value into EAX
    mov ebx, [val2]    ; Load second value into EBX
    mov ecx, [val3]    ; Load third value into ECX
    mov edx, [val4]    ; Load fourth value into EDX
    
    ; Calculate sum using registers
    add eax, ebx       ; EAX = EAX + EBX
    add eax, ecx       ; EAX = EAX + ECX
    add eax, edx       ; EAX = EAX + EDX
    ; Now EAX contains the sum of all four values (100)
    
    ; Exit the program
    ; On Linux, we use syscall to exit
    mov ebx, 0         ; Exit status
    mov eax, 1         ; sys_exit syscall number
    int 0x80           ; Call kernel
section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0

section .bss
    result resb 4

section .text
    global _start

_start:
    ; Load values into registers
    mov eax, 10      ; First number
    mov ebx, 20      ; Second number
    
    ; Add the values in registers
    add eax, ebx     ; eax = eax + ebx (eax now contains 30)
    
    ; Store the result
    mov [result], eax
    
    ; Print a message
    mov ecx, result_msg
    mov edx, 12
    mov ebx, 1
    mov eax, 4
    int 0x80
    
    ; Convert result to string and print (simplified version)
    ; For this example, we'll just print the result as a number in EAX
    ; by converting to ASCII
    
    mov eax, [result]  ; Load the result
    add eax, '0'       ; Convert to ASCII (works only for single digit)
    mov [result], al   ; Store as character
    
    ; Print the result
    mov ecx, result
    mov edx, 1
    mov ebx, 1
    mov eax, 4
    int 0x80
    
    ; Print newline
    mov ecx, newline
    mov edx, 1
    mov ebx, 1
    mov eax, 4
    int 0x80
    
    ; Exit
    mov eax, 1
    mov ebx, 0
    int 0x80
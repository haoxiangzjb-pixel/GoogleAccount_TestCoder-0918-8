section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0

section .bss
    result resb 10

section .text
    global _start

_start:
    ; Load values into registers
    mov eax, 25      ; First number in EAX
    mov ebx, 17      ; Second number in EBX
    
    ; Add the values
    add eax, ebx     ; EAX = EAX + EBX
    
    ; Store the result
    mov [result], eax
    
    ; Print result message
    mov ecx, result_msg
    mov ebx, 1       ; stdout
    mov edx, 12      ; length of message
    mov eax, 4       ; sys_write
    int 0x80
    
    ; Convert result to string and print
    mov eax, [result]
    call print_number
    
    ; Print newline
    mov ecx, newline
    mov ebx, 1       ; stdout
    mov edx, 1       ; length of newline
    mov eax, 4       ; sys_write
    int 0x80
    
    ; Exit program
    mov eax, 1       ; sys_exit
    xor ebx, ebx     ; exit status
    int 0x80

; Function to print a number
print_number:
    push eax
    push ebx
    push ecx
    push edx
    
    mov ebx, 10      ; divisor
    mov ecx, 0       ; digit counter
    
convert_loop:
    xor edx, edx     ; clear remainder
    div ebx          ; divide by 10
    add dl, '0'      ; convert to ASCII
    push dx          ; save digit on stack
    inc ecx          ; increment digit counter
    test eax, eax    ; check if quotient is zero
    jnz convert_loop ; if not, continue
    
print_digits:
    cmp ecx, 0       ; check if all digits printed
    jz done_print    ; if yes, finish
    pop eax          ; get digit from stack
    mov [result], al ; store in result buffer
    mov ecx, result  ; point to digit
    mov ebx, 1       ; stdout
    mov edx, 1       ; length of character
    mov eax, 4       ; sys_write
    int 0x80
    dec ecx          ; decrement digit counter
    jmp print_digits ; continue printing
    
done_print:
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
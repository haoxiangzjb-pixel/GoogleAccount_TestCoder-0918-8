section .text
    global add_numbers

; Function to add two numbers
; Input: two integers passed as parameters on the stack
; Output: result in EAX register
add_numbers:
    push ebp
    mov ebp, esp
    
    ; Load the two parameters from stack
    mov eax, [ebp + 8]   ; First parameter
    mov edx, [ebp + 12]  ; Second parameter (using edx instead of ebx to avoid modifying ebx which might be a callee-saved register)
    
    ; Add the two numbers
    add eax, edx         ; Result stored in EAX
    
    ; Restore stack frame and return
    mov esp, ebp
    pop ebp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
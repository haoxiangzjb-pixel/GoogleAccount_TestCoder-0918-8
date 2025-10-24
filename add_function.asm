section .text
global add_numbers

; Function to add two numbers
; Input: two integers in registers eax and ebx
; Output: result in eax
add_numbers:
    add eax, ebx      ; Add ebx to eax, result in eax
    ret               ; Return to caller
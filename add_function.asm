section .text
    global add_numbers

; Function: add_numbers
; Parameters: two integers passed in rdi and rsi (first and second)
; Returns: sum in rax
add_numbers:
    mov rax, rdi    ; Move first parameter to rax
    add rax, rsi    ; Add second parameter to rax
    ret             ; Return with result in rax
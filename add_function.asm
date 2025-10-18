; Assembly function to add two numbers
; Function signature: int add(int a, int b)

section .text
    global add

add:
    ; Function prologue
    push    ebp
    mov     ebp, esp

    ; Load the two parameters from the stack
    mov     eax, [ebp + 8]    ; First parameter (a)
    mov     edx, [ebp + 12]   ; Second parameter (b)

    ; Add the two numbers
    add     eax, edx          ; eax = eax + edx

    ; Function epilogue
    mov     esp, ebp
    pop     ebp
    ret                       ; Return with result in eax
; x86汇编程序 - 使用寄存器计算和
section .data
    result_msg db 'Sum of registers: ', 0
    newline db 10, 0

section .bss
    result resb 10

section .text
    global _start

_start:
    ; 使用寄存器进行计算
    mov eax, 10      ; 将10放入eax
    mov ebx, 20      ; 将20放入ebx
    mov ecx, 30      ; 将30放入ecx
    mov edx, 40      ; 将40放入edx

    ; 计算eax + ebx + ecx + edx
    add eax, ebx     ; eax = eax + ebx = 10 + 20 = 30
    add eax, ecx     ; eax = eax + ecx = 30 + 30 = 60
    add eax, edx     ; eax = eax + edx = 60 + 40 = 100

    ; 将结果保存到内存中
    mov [result], eax

    ; 退出程序
    mov eax, 1       ; sys_exit
    mov ebx, 0       ; exit status
    int 0x80
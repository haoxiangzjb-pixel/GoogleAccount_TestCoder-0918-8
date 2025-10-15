; x86汇编程序 - 使用寄存器计算和
section .data
    msg db 'The sum is: ', 0

section .bss
    result resb 4

section .text
    global _start

_start:
    ; 初始化寄存器
    mov eax, 5       ; 将值5放入eax
    mov ebx, 15      ; 将值15放入ebx
    mov ecx, 25      ; 将值25放入ecx
    mov edx, 35      ; 将值35放入edx

    ; 使用寄存器执行加法运算
    add eax, ebx     ; eax = eax + ebx = 5 + 15 = 20
    add eax, ecx     ; eax = eax + ecx = 20 + 25 = 45
    add eax, edx     ; eax = eax + edx = 45 + 35 = 80

    ; 将计算结果存储到内存位置
    mov [result], eax

    ; 程序正常退出
    mov eax, 1       ; 系统调用号 (sys_exit)
    xor ebx, ebx     ; 退出状态码为0
    int 0x80         ; 调用内核
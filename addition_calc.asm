; x86汇编程序 - 使用寄存器计算和
; 文件名: addition_calc.asm

section .data
    ; 数据段（可选）
    result_msg db 'The sum is: ', 0
    result_msg_len equ $ - result_msg

section .bss
    ; 未初始化数据段
    sum resb 4

section .text
    global _start

_start:
    ; 将两个数加载到寄存器中并计算和
    mov eax, 15      ; 将第一个数(15)加载到EAX寄存器
    mov ebx, 25      ; 将第二个数(25)加载到EBX寄存器
    add eax, ebx     ; EAX = EAX + EBX，计算和
    mov [sum], eax   ; 将结果保存到内存中
    
    ; 退出程序
    mov eax, 1       ; 系统调用号 (sys_exit)
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核
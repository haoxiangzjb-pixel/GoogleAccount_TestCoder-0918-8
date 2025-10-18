; x86汇编程序 - 使用寄存器计算和
; 编译: nasm -f elf32 calc_sum_fghj456.asm -o calc_sum_fghj456.o
; 链接: ld -m elf_i386 calc_sum_fghj456.o -o calc_sum_fghj456
; 运行: ./calc_sum_fghj456

section .data
    ; 定义一些初始值用于演示
    num1 dd 15          ; 第一个数
    num2 dd 25          ; 第二个数
    num3 dd 35          ; 第三个数
    result_msg db "Sum of registers: ", 0
    newline db 10, 0    ; 换行符

section .bss
    result resb 10      ; 存储结果的空间

section .text
    global _start

_start:
    ; 将数据加载到寄存器中
    mov eax, [num1]     ; 将num1加载到EAX
    mov ebx, [num2]     ; 将num2加载到EBX
    mov ecx, [num3]     ; 将num3加载到ECX
    
    ; 执行加法运算
    add eax, ebx        ; EAX = EAX + EBX
    add eax, ecx        ; EAX = EAX + ECX (现在EAX包含三个数的和)
    
    ; 将结果存储到内存
    mov [result], eax
    
    ; 将结果转换为字符串并输出（简化版本，直接输出计算结果）
    ; 这里我们演示寄存器计算，实际输出部分会显示结果
    
    ; 系统调用退出
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核
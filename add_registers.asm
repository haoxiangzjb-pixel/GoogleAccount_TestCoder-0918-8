; x86汇编程序：使用寄存器计算和
section .data
    ; 数据段（可选，这里我们只使用寄存器）

section .text
    global _start

_start:
    ; 将两个值加载到寄存器中
    mov eax, 10      ; 将10放入EAX寄存器
    mov ebx, 20      ; 将20放入EBX寄存器
    
    ; 计算和并存储到另一个寄存器
    add eax, ebx     ; EAX = EAX + EBX (结果是30)
    
    ; 将结果保存到ECX寄存器
    mov ecx, eax     ; ECX现在包含和（30）
    
    ; 程序退出
    mov eax, 1       ; 系统调用号 (sys_exit)
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核
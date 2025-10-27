; x86汇编程序：使用寄存器计算和
section .data
    ; 数据段（如果需要的话）

section .bss
    ; 未初始化数据段

section .text
    global _start

_start:
    ; 将值加载到寄存器中
    mov eax, 15      ; 第一个数
    mov ebx, 25      ; 第二个数
    
    ; 执行加法运算
    add eax, ebx     ; eax = eax + ebx (结果为40)
    
    ; 此时eax寄存器包含两数之和
    ; 可以将结果存储到内存或其他寄存器
    mov ecx, eax     ; 将结果复制到ecx寄存器
    
    ; 程序退出
    ; 在实际程序中，您可能需要将结果保存到内存位置
    mov [result_storage], eax  ; 存储结果到内存

    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核

section .data
    result_storage dd 0    ; 用于存储计算结果的内存位置
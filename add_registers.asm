section .text
    global _start

_start:
    ; 将两个数字加载到寄存器中
    mov eax, 10      ; 将第一个数10加载到EAX寄存器
    mov ebx, 20      ; 将第二个数20加载到EBX寄存器
    
    ; 计算和
    add eax, ebx     ; 将EBX的值加到EAX中，结果存储在EAX中
    
    ; 程序退出，将和作为退出码
    mov eax, 1       ; sys_exit系统调用号
    int 0x80         ; 调用内核
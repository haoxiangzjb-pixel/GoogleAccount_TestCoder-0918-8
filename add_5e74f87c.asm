section .text
    global add_numbers

; Функция сложения двух 32-битных чисел
; Входные параметры:
;   eax - первое число
;   ebx - второе число
; Выходное значение:
;   eax - сумма (eax + ebx)

add_numbers:
    add eax, ebx    ; Сложить eax и ebx, результат в eax
    ret             ; Вернуться из функции

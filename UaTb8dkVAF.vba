' Función para calcular el IVA
Function CalcularIVA(importe As Double, Optional tasaIVA As Double = 0.19) As Double
    ' Calcula el monto de IVA basado en el importe y la tasa de IVA
    CalcularIVA = importe * tasaIVA
End Function

' Función para calcular el total con IVA incluido
Function CalcularTotalConIVA(importe As Double, Optional tasaIVA As Double = 0.19) As Double
    ' Calcula el total incluyendo el IVA
    CalcularTotalConIVA = importe + (importe * tasaIVA)
End Function

' Subrutina de ejemplo para demostrar el uso de las funciones
Sub EjemploUsoIVA()
    Dim importeBase As Double
    Dim iva As Double
    Dim total As Double
    
    importeBase = 1000 ' Ejemplo de importe base
    
    iva = CalcularIVA(importeBase)
    total = CalcularTotalConIVA(importeBase)
    
    Debug.Print "Importe base: " & importeBase
    Debug.Print "IVA (19%): " & iva
    Debug.Print "Total con IVA: " & total
End Sub
Attribute VB_Name = "Module1"
' Function to calculate sum of cells
Function SumCells(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    
    total = 0
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Subroutine to demonstrate usage of the function
Sub ExampleUsage()
    Dim result As Double
    result = SumCells(Range("A1:A10"))
    MsgBox "Sum of cells A1:A10 is: " & result
End Sub

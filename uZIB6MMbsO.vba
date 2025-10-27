' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 255) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns (assuming dates are in column C)
    On Error Resume Next
    ws.Columns("C:C").NumberFormat = "mm/dd/yyyy"
    On Error GoTo 0
    
    ' Format currency columns (assuming currency is in column D)
    On Error Resume Next
    ws.Columns("D:D").NumberFormat = "$#,##0.00"
    On Error GoTo 0
    
    ' Format the first column as text if needed
    ws.Columns("A:A").NumberFormat = "@"
    
    ' Adjust row height
    ws.Rows.RowHeight = 15
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub

' Optional: Subroutine to run the formatting automatically when opening the workbook
Sub Auto_Open()
    Call FormatExcelSheet
End Sub
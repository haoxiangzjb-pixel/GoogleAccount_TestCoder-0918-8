' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    ' Format headers
    With Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(55, 96, 146)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Add borders
    With Range("A1:Z100").Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format alternate rows
    Dim i As Integer
    For i = 2 To 100 Step 2
        Rows(i).Interior.Color = RGB(242, 242, 242)
    Next i
    
    ' Format numbers in specific columns (if they contain numbers)
    With Range("B:B, D:D, F:F")
        .NumberFormat = "#,##0.00"
    End With
    
    MsgBox "Excel sheet formatting completed successfully!"
End Sub

' Optional: Auto-run formatting when sheet is activated
Private Sub Worksheet_Activate()
    ' Uncomment the next line if you want formatting to run automatically when sheet is selected
    ' Call FormatExcelSheet
End Sub
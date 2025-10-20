' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format alternating row colors
    Dim i As Long
    Dim lastRow As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
        Else
            ws.Rows(i).Interior.Color = RGB(255, 255, 255) ' White
        End If
    Next i
    
    ' Add borders to the used range
    ws.UsedRange.Borders.LineStyle = xlContinuous
    ws.UsedRange.Borders.Weight = xlThin
    
    ' Format date columns (assuming column with dates is identified)
    Dim cell As Range
    For Each cell In ws.UsedRange.Columns
        If IsDate(cell.Cells(2).Value) Then ' Check second row assuming first is header
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub

' Optional: Auto-run the formatting when the workbook opens
Private Sub Workbook_Open()
    ' Uncomment the next line if you want the formatting to run automatically when the workbook opens
    ' Call FormatExcelSheet
End Sub
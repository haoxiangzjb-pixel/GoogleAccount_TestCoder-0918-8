Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (first row)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Dark blue background
        .Font.Color = RGB(255, 255, 255)   ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns if any (assuming dates might be in columns with "date" in header)
    Dim cell As Range
    For Each cell In ws.Rows(1).UsedRange
        If InStr(LCase(cell.Value), "date") > 0 Then
            ws.Columns(cell.Column).NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Format number columns (assuming numbers might be in columns with "amount", "price", "cost", "value" in header)
    For Each cell In ws.Rows(1).UsedRange
        If InStr(LCase(cell.Value), "amount") > 0 Or _
           InStr(LCase(cell.Value), "price") > 0 Or _
           InStr(LCase(cell.Value), "cost") > 0 Or _
           InStr(LCase(cell.Value), "value") > 0 Then
            ws.Columns(cell.Column).NumberFormat = "#,##0.00"
        End If
    Next cell
    
    MsgBox "Worksheet formatting completed!", vbInformation
End Sub
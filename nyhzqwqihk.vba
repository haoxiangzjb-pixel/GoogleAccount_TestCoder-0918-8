Attribute VB_Name = "FormatSheetMacro"
Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (assuming first row contains headers)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(55, 96, 140) ' Dark blue background
        .Font.Color = RGB(255, 255, 255)   ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the entire sheet with borders
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format numbers in the sheet (if any)
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            ' Format numbers with 2 decimal places
            If cell.Value Like "*.*" Then
                cell.NumberFormat = "#,##0.00"
            Else
                cell.NumberFormat = "#,##0"
            End If
        End If
    Next cell
    
    ' Add alternating row colors for better readability
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    MsgBox "Excel sheet formatted successfully!", vbInformation, "Format Complete"
End Sub

' Additional subroutine to format specific ranges
Sub FormatTableRange()
    Dim rng As Range
    Set rng = Selection ' User should select the range first
    
    ' Format selected range as a table
    With rng
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
        
        ' Format header row if it's the first row of the selection
        .Rows(1).Font.Bold = True
        .Rows(1).Interior.Color = RGB(79, 129, 189)
        .Rows(1).Font.Color = RGB(255, 255, 255)
        
        ' Format alternating rows
        Dim i As Long
        For i = 2 To .Rows.Count Step 2
            .Rows(i).Interior.Color = RGB(217, 225, 242)
        Next i
    End With
End Sub
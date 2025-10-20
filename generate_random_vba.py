import random
import string
import os

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"macro_{random_string}.vba"

def create_random_vba_file():
    # VBA macro content
    vba_content = """' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format the first column as date if it contains dates
    Dim cell As Range
    For Each cell In ws.Columns(1).Rows
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
        ' Only check first few rows to avoid performance issues
        If cell.Row > 10 Then Exit For
    Next cell
    
    ' Format currency columns (assuming columns containing "Price" or "Cost" in header)
    Dim col As Integer
    For col = 1 To ws.UsedRange.Columns.Count
        If InStr(LCase(ws.Cells(1, col).Value), "price") > 0 Or _
           InStr(LCase(ws.Cells(1, col).Value), "cost") > 0 Or _
           InStr(LCase(ws.Cells(1, col).Value), "amount") > 0 Or _
           InStr(LCase(ws.Cells(1, col).Value), "total") > 0 Then
            ws.Columns(col).NumberFormat = "$#,##0.00"
        End If
    Next col
    
    ' Add alternating row colors
    Dim rng As Range
    Set rng = ws.UsedRange.Offset(1, 0).Resize(ws.UsedRange.Rows.Count - 1, ws.UsedRange.Columns.Count)
    
    Dim i As Integer
    For i = 1 To rng.Rows.Count Step 2
        rng.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    MsgBox "Excel sheet formatted successfully!", vbInformation
End Sub"""

    # Generate random filename
    random_filename = generate_random_vba_filename()
    
    # Write the VBA content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_random_vba_file()
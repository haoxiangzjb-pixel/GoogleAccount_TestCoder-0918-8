with Random_Math_Pkg;
with Ada.Text_IO; use Ada.Text_IO;

procedure Demo_Math is
   Result : Integer;
begin
   -- Test addition
   Result := Random_Math_Pkg.Add(5, 3);
   Put_Line("5 + 3 = " & Integer'Image(Result));
   
   -- Test subtraction
   Result := Random_Math_Pkg.Subtract(10, 4);
   Put_Line("10 - 4 = " & Integer'Image(Result));
   
   -- Test multiplication
   Result := Random_Math_Pkg.Multiply(6, 7);
   Put_Line("6 * 7 = " & Integer'Image(Result));
   
   -- Test division
   declare
      Float_Result : Float := Random_Math_Pkg.Divide(15, 3);
   begin
      Put_Line("15 / 3 = " & Float'Image(Float_Result));
   end;
   
   -- Test power
   Result := Random_Math_Pkg.Power(2, 8);
   Put_Line("2 ^ 8 = " & Integer'Image(Result));
   
   -- Test factorial
   Result := Random_Math_Pkg.Factorial(5);
   Put_Line("5! = " & Integer'Image(Result));
   
   -- Test max
   Result := Random_Math_Pkg.Max(15, 23);
   Put_Line("Max of 15 and 23 = " & Integer'Image(Result));
   
   -- Test min
   Result := Random_Math_Pkg.Min(15, 23);
   Put_Line("Min of 15 and 23 = " & Integer'Image(Result));
   
   Put_Line("All mathematical operations completed successfully!");
end Demo_Math;
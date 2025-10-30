package body Math_Pkg is
   
   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      Exp : Integer := Integer(Exponent);
   begin
      if Exponent = 0.0 then
         return 1.0;
      elsif Exponent = Float(Exp) and then Exp > 0 then
         for I in 1..Exp loop
            Result := Result * Base;
         end loop;
      else
         -- For negative or fractional exponents, use a simple approximation
         -- In a real implementation, you would use a more sophisticated algorithm
         Result := Base ** Exponent;  -- Ada's built-in exponentiation
      end if;
      return Result;
   end Power;
   
   function Sqrt(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.00001;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      else
         -- Newton's method for finding square root
         loop
            exit when abs(X * X - Value) < Tolerance;
            X := (X + Value / X) / 2.0;
         end loop;
         return X;
      end if;
   end Sqrt;
   
   function Abs_Val(Value : Float) return Float is
   begin
      if Value >= 0.0 then
         return Value;
      else
         return -Value;
      end if;
   end Abs_Val;

end Math_Pkg;
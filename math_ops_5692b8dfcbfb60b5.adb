package body Math_Ops_5692b8dfcbfb60b5 is

   function Add (Left, Right : Integer) return Integer is
   begin
      return Left + Right;
   end Add;

   function Subtract (Left, Right : Integer) return Integer is
   begin
      return Left - Right;
   end Subtract;

   function Multiply (Left, Right : Integer) return Integer is
   begin
      return Left * Right;
   end Multiply;

   function Divide (Left, Right : Integer) return Integer is
   begin
      if Right = 0 then
         raise Constraint_Error with "Деление на ноль";
      end if;
      return Left / Right;
   end Divide;

   function Power (Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
   begin
      for I in 1 .. Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;

   function Factorial (N : Natural) return Natural is
      Result : Natural := 1;
   begin
      for I in 2 .. N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

   function Absolute_Value (Value : Integer) return Integer is
   begin
      if Value < 0 then
         return -Value;
      else
         return Value;
      end if;
   end Absolute_Value;

   function Min (Left, Right : Integer) return Integer is
   begin
      if Left < Right then
         return Left;
      else
         return Right;
      end if;
   end Min;

   function Max (Left, Right : Integer) return Integer is
   begin
      if Left > Right then
         return Left;
      else
         return Right;
      end if;
   end Max;

end Math_Ops_5692b8dfcbfb60b5;

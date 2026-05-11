package Math_Ops_5692b8dfcbfb60b5 is

   -- Базовые арифметические операции
   function Add (Left, Right : Integer) return Integer;
   function Subtract (Left, Right : Integer) return Integer;
   function Multiply (Left, Right : Integer) return Integer;
   function Divide (Left, Right : Integer) return Integer;

   -- Дополнительные математические функции
   function Power (Base : Integer; Exponent : Natural) return Integer;
   function Factorial (N : Natural) return Natural;
   function Absolute_Value (Value : Integer) return Integer;
   function Min (Left, Right : Integer) return Integer;
   function Max (Left, Right : Integer) return Integer;

end Math_Ops_5692b8dfcbfb60b5;

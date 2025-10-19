(* OCaml module for mathematical functions *)
module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* Power and exponentiation *)
  let power base exp = base ** exp
  let square x = x *. x
  let cube x = x *. x *. x

  (* Trigonometric functions *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x
  let asin x = Stdlib.asin x
  let acos x = Stdlib.acos x
  let atan x = Stdlib.atan x
  let atan2 y x = Stdlib.atan2 y x

  (* Logarithmic and exponential functions *)
  let exp x = Stdlib.exp x
  let log x = Stdlib.log x  (* Natural logarithm *)
  let log10 x = Stdlib.log10 x
  let log_base base x = (log x) /. (log base)

  (* Square root and absolute value *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      Stdlib.sqrt x
  let abs x = Stdlib.abs_float x

  (* Constants *)
  let pi = Stdlib.pi
  let e = exp 1.0

  (* Minimum and maximum *)
  let min x y = if x < y then x else y
  let max x y = if x > y then x else y

  (* Factorial (for integers) *)
  let factorial n =
    if n < 0 then 
      failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec gcd_helper a b =
      if b = 0 then abs a
      else gcd_helper b (a mod b)
    in
    gcd_helper (abs a) (abs b)

  (* Round to specified decimal places *)
  let round_to_decimal_places n x =
    let multiplier = 10.0 ** (float_of_int n) in
    (floor (x *. multiplier)) /. multiplier

  (* Check if number is prime *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let limit = int_of_float (sqrt (float_of_int n)) in
      let rec check_divisor i =
        if i > limit then true
        else if n mod i = 0 then false
        else check_divisor (i + 2)
      in
      check_divisor 3
end
(* OCaml module for mathematical functions *)
module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y

  (* Power and exponential functions *)
  let power base exponent = base ** exponent
  let square x = x *. x
  let cube x = x *. x *. x
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else sqrt x

  (* Trigonometric functions *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x

  (* Logarithmic functions *)
  let ln x = log x
  let log10 x = log10 x
  let log_base base x = (log x) /. (log base)

  (* Absolute value *)
  let abs x = if x >= 0.0 then x else -. x

  (* Maximum and minimum *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y

  (* Factorial *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec gcd_aux a b =
      if b = 0 then a
      else gcd_aux b (a mod b)
    in
    gcd_aux (abs a) (abs b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)

  (* Check if number is prime *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisors i =
        if i * i > n then true
        else if n mod i = 0 then false
        else check_divisors (i + 2)
      in
      check_divisors 3
end
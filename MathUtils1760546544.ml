let pi = 3.141592653589793238

let e = 2.718281828459045235

let square x = x *. x

let cube x = x *. x *. x

let power base exponent = base ** exponent

let factorial n =
  if n < 0 then invalid_arg "factorial: negative argument";
  let rec aux acc i = if i <= 1 then acc else aux (acc * i) (i - 1) in
  aux 1 n

let gcd a b =
  let rec aux a b = if b = 0 then a else aux b (a mod b) in
  aux (abs a) (abs b)

let lcm a b = if a = 0 || b = 0 then 0 else abs (a * b) / (gcd a b)

let fibonacci n =
  if n < 0 then invalid_arg "fibonacci: negative argument";
  let rec aux a b i = if i = 0 then a else aux b (a + b) (i - 1) in
  aux 0 1 n

let is_prime n =
  if n <= 1 then false
  else if n = 2 then true
  else if n mod 2 = 0 then false
  else
    let rec check i =
      if i * i > n then true
      else if n mod i = 0 then false
      else check (i + 2)
    in
    check 3

let degrees_to_radians deg = deg *. pi /. 180.0

let radians_to_degrees rad = rad *. 180.0 /. pi

let hypotenuse a b = sqrt (square a +. square b)

let quadratic_roots a b c =
  let discriminant = b *. b -. 4.0 *. a *. c in
  if discriminant < 0.0 then None
  else if discriminant = 0.0 then Some ((-.b) /. (2.0 *. a), (-.b) /. (2.0 *. a))
  else
    let sqrt_discriminant = sqrt discriminant in
    let root1 = ((-.b) +. sqrt_discriminant) /. (2.0 *. a) in
    let root2 = ((-.b) -. sqrt_discriminant) /. (2.0 *. a) in
    Some (root1, root2)

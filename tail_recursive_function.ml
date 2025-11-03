(* A tail-recursive OCaml function that calculates the factorial of a number *)
let factorial n =
  let rec factorial_helper acc i =
    if i <= 1 then acc
    else factorial_helper (acc * i) (i - 1)
  in
  if n < 0 then invalid_arg "factorial: input must be non-negative"
  else factorial_helper 1 n

(* Example usage *)
let () =
  Printf.printf "Factorial of 5 is: %d\n" (factorial 5);
  Printf.printf "Factorial of 0 is: %d\n" (factorial 0)
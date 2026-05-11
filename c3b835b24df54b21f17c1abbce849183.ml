(* Função fatorial recursiva de cauda em OCaml *)

let factorial n =
  let rec aux acc i =
    if i <= 1 then acc
    else aux (acc * i) (i - 1)
  in
  aux 1 n

(* Exemplo de uso:
   let result = factorial 5;;  (* Retorna 120 *)
*)

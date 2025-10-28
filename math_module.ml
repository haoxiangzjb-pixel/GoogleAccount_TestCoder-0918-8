(* OCaml数学函数模块 *)
module Math = struct
  (* 基本算术运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* 幂运算 *)
  let power base exp = base ** exp
  
  (* 平方根 *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      Stdlib.sqrt x

  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x

  (* 最大值和最小值 *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y

  (* 三角函数 *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x

  (* 对数函数 *)
  let log x = 
    if x <= 0.0 then 
      failwith "Logarithm of non-positive number"
    else 
      Stdlib.log x

  let log10 x = 
    if x <= 0.0 then 
      failwith "Logarithm of non-positive number"
    else 
      Stdlib.log10 x

  (* 圆周率 *)
  let pi = Stdlib.pi

  (* 取整函数 *)
  let floor x = Stdlib.floor x
  let ceil x = Stdlib.ceil x

  (* 指数函数 *)
  let exp x = Stdlib.exp x

  (* 模运算 *)
  let modulo x y = 
    if y = 0.0 then 
      failwith "Modulo by zero"
    else 
      x -. (floor (x /. y)) *. y
end
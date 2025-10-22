(* OCaml模块：封装数学函数 *)
module Math = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else -.x

  (* 计算两数的最大值 *)
  let max a b = if a >= b then a else b

  (* 计算两数的最小值 *)
  let min a b = if a <= b then a else b

  (* 计算幂次方 *)
  let power base exp = 
    if exp = 0 then 1.0
    else 
      let rec pow acc n = 
        if n = 0 then acc
        else pow (acc *. base) (n - 1)
      in pow 1.0 exp

  (* 计算阶乘 *)
  let factorial n = 
    let rec fact acc i = 
      if i > n then acc
      else fact (acc * i) (i + 1)
    in fact 1 1

  (* 计算圆的面积 *)
  let circle_area radius = 3.141592653589793 *. (square radius)

  (* 计算圆的周长 *)
  let circle_circumference radius = 2.0 *. 3.141592653589793 *. radius

  (* 判断一个数是否为质数 *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisor i =
        if i * i > n then true
        else if n mod i = 0 then false
        else check_divisor (i + 2)
      in check_divisor 3
end

(* 提供一些便捷函数 *)
let square x = Math.square x
let cube x = Math.cube x
let abs x = Math.abs x
let max a b = Math.max a b
let min a b = Math.min a b
let power base exp = Math.power base exp
let factorial n = Math.factorial n
let circle_area radius = Math.circle_area radius
let circle_circumference radius = Math.circle_circumference radius
let is_prime n = Math.is_prime n
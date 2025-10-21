(* OCaml模块：封装数学函数 *)
module Math = struct
  (* 基本运算函数 *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then failwith "Division by zero"
    else x / y

  (* 幂运算和平方根 *)
  let power base exp = 
    if exp < 0 then 
      failwith "Negative exponent not supported for integer"
    else 
      let rec pow acc n = 
        if n = 0 then acc
        else pow (acc * base) (n - 1)
      in pow 1 exp

  let square x = x * x
  let cube x = x * x * x

  (* 绝对值 *)
  let abs x = if x < 0 then -x else x

  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* 检查数字是否为偶数或奇数 *)
  let is_even x = x mod 2 = 0
  let is_odd x = x mod 2 <> 0

  (* 阶乘 *)
  let factorial n = 
    if n < 0 then failwith "Factorial not defined for negative numbers"
    else 
      let rec fact acc i = 
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in fact 1 n

  (* 求两个数的最大公约数 *)
  let gcd a b = 
    let rec gcd_helper a b = 
      if b = 0 then a
      else gcd_helper b (a mod b)
    in abs (gcd_helper a b)

  (* 求两个数的最小公倍数 *)
  let lcm a b = 
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)
end

(* 一些实用函数 *)
let pi = 3.141592653589793238
let e = 2.718281828459045235

(* 三角函数（以弧度为单位） *)
let sin x = sin x
let cos x = cos x
let tan x = tan x

(* 对数函数 *)
let log x = log x  (* 自然对数 *)
let log10 x = log10 x
let log_base base x = log x /. log base

(* 指数函数 *)
let exp x = exp x

(* 示例用法 *)
let () = 
  print_endline "Math module loaded successfully!";
  print_endline ("2 + 3 = " ^ string_of_int (Math.add 2 3));
  print_endline ("5! = " ^ string_of_int (Math.factorial 5));
  print_endline ("GCD of 12 and 8 = " ^ string_of_int (Math.gcd 12 8))
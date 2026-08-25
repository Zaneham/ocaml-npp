(* lint_demo.ml -- trips a few olint rules on purpose, to test squiggles *)

let a xs x = xs @ [x]                 (* W012: append at the end *)
let b x = if x = true then 1 else 2   (* W013: x = true *)
let c s = Printf.sprintf "%s" s       (* W014: pointless sprintf *)
let d o = match o with Some x -> x | None -> 0   (* W015: Option.value *)
let e () = try risky () with _ -> 0   (* W011: catch-all try *)

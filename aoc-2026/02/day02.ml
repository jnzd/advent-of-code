type color = R | O | Y | G | B | V

let of_char = function
  | 'r' -> R | 'o' -> O | 'y' -> Y | 'g' -> G | 'b' -> B | 'v' -> V
  | c -> failwith (Printf.sprintf "bad color: %c" c)

let to_int = function
  | R -> 0 | O -> 1 | Y -> 2 | G -> 3 | B -> 4 | V -> 5

let pmod a m = ((a mod m) + m) mod m

let distance = function
  | at, next when at = next -> 6
  | at, next -> pmod (next - at) 6

let ans =
  In_channel.with_open_text Sys.argv.(1) In_channel.input_all
  |> String.to_seq
  |> Seq.map of_char
  |> Seq.map to_int
  |> Seq.fold_left (fun acc n -> acc + (distance ((pmod acc 6), n))) 0

let () =
  Printf.printf "%d" ans
  
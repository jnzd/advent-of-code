type color = R | O | Y | G | B | V

let of_char = function
  | 'r' -> R | 'o' -> O | 'y' -> Y | 'g' -> G | 'b' -> B | 'v' -> V
  | c -> failwith (Printf.sprintf "bad color: %c" c)

let position = function
  | R -> 0 | O -> 1 | Y -> 2 | G -> 3 | B -> 4 | V -> 5

(* position in the part 2 order: r, v, b, g, y, o *)
let rank = function
  | R -> 0 | V -> 1 | B -> 2 | G -> 3 | Y -> 4 | O -> 5

let pmod a m = ((a mod m) + m) mod m

let distance = function
  | at, next when at = next -> 6
  | at, next -> pmod (next - at) 6

let total_distance colors =
  List.fold_left (fun acc c -> acc + distance (pmod acc 6, position c)) 0 colors

let colors =
  In_channel.with_open_text Sys.argv.(1) In_channel.input_all
  |> String.trim
  |> String.to_seq
  |> Seq.map of_char
  |> List.of_seq

let part1 = total_distance colors

let part2 =
  colors
  |> List.sort (fun a b -> Int.compare (rank a) (rank b))
  |> total_distance

let () =
  Printf.printf "Part 1: %d\nPart 2: %d\n" part1 part2

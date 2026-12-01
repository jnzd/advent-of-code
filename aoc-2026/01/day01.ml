module IntMap = Map.Make (Int)

let rec take n lst =
  match (n, lst) with
  | (0, _) -> []
  | (_, []) -> []
  | (n, x :: xs) -> x :: take (n - 1) xs

let f (filename: string) : int =
  let m = IntMap.empty in
  let ic = open_in filename in
  let rec aux acc =
    match input_line ic with
    | line -> let count = let i = int_of_string line in
                          match IntMap.find_opt i acc with
                          | Some v -> v + 1
                          | None -> 1
              in aux (IntMap.add (int_of_string line) count acc)
    | exception End_of_file -> close_in ic; acc
  in
  let m = aux m in
  let sorted =
    IntMap.bindings m
    |> List.sort (fun (_, v1) (_, v2) -> compare v2 v1)
  in
  List.fold_left (fun acc (k, v) -> acc * k) 1 (take 3 sorted)

let () =
  let filename = Sys.argv.(1) in
  print_int(f filename)



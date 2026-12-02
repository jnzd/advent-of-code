module IntMap = Map.Make (Int)

let take3 lst = match lst with
                | x1 :: x2 :: x3 :: _ -> [x1; x2; x3]
                | _ -> []

let ans part : int =
  let f1 acc id =
    let count = match IntMap.find_opt id acc with
      | Some v -> v + 1
      | None -> 1
    in IntMap.add id count acc
  in
  let f3 acc (k, _) = acc * k in
  In_channel.with_open_text Sys.argv.(1) In_channel.input_all
  |> String.split_on_char '\n'
  |> List.map int_of_string
  |> List.fold_left f1 (IntMap.empty)
  |> IntMap.bindings
  |> List.sort part
  |> take3
  |> List.fold_left f3 1

let () =
  let part1 (_, v1) (_, v2) = compare v2 v1 in
  let part2 (_, v1) (_, v2) = compare v1 v2 in
  print_int(ans part1);
  print_newline ();
  print_int(ans part2);


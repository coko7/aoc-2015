defmodule AOC2015Day1 do
  def track_floor?([], floor, moves, basement_reach), do: {floor, moves, basement_reach}

  def track_floor?([head | tail], floor, moves, basement_reach) do
    basement_reach =
      if floor == -1 and basement_reach == -1 do
        moves
      else
        basement_reach
      end

    case head do
      ?( -> track_floor?(tail, floor + 1, moves + 1, basement_reach)
      ?) -> track_floor?(tail, floor - 1, moves + 1, basement_reach)
      _ -> track_floor?(tail, floor, moves, basement_reach)
    end
  end

  def solve(input) when is_binary(input) do
    input |> String.to_charlist() |> track_floor?(0, 0, -1)
  end
end

{:ok, input} = File.read("../data/inputs/01.txt")
{floor, moves, basement_reach} = AOC2015Day1.solve(input)

IO.puts("floor: #{floor}, moves: #{moves}, basment reached at: #{basement_reach}")

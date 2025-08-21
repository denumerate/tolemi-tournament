defmodule Tournament do
  alias Tournament.Record

  require Logger

  @doc """
  Given `input` lines representing two teams and whether the first of them won,
  lost, or reached a draw, separated by semicolons, calculate the statistics
  for each team's number of games played, won, drawn, lost, and total points
  for the season, and return a nicely-formatted string table.

  A win earns a team 3 points, a draw earns 1 point, and a loss earns nothing.

  Order the outcome by most total points for the season, and settle ties by
  listing the teams in alphabetical order.

  ## Regarding Perfomance

  This function will handle it's two inputs differently.
  If a list of raw data is passed it is assumed that all values can fit in
  memory, so the more CPU efficient `Enum` will be used.
  If instead a file path is provided that file will be streamed line by line
  to ensure that memory is handled well.
  """
  @spec tally(input :: list(String.t()) | String.t()) :: String.t()
  def tally(input) when is_list(input) do
    input
    |> Enum.map(&parse_line/1)
    |> Enum.reduce(Record.new(), &handle_line/2)
    |> to_string()
  end

  def tally(input) when is_binary(input) do
    input
    |> File.stream!()
    |> Stream.map(&parse_line/1)
    |> Enum.reduce(Record.new(), &handle_line/2)
    |> to_string()
  end

  defp parse_line(line) do
    String.split(line, ";")
  end

  defp handle_line([t1, t2, outcome], acc) do
    case outcome do
      "win" ->
        acc
        |> Record.add_win(t1)
        |> Record.add_loss(t2)

      "loss" ->
        acc
        |> Record.add_loss(t1)
        |> Record.add_win(t2)

      "draw" ->
        acc
        |> Record.add_draw(t1)
        |> Record.add_draw(t2)

      _ ->
        Logger.error("invalid outcome", %{outcome: outcome})
        acc
    end
  end

  defp handle_line(line, acc) do
    Logger.error("parsing failed", %{result: line})
    acc
  end
end

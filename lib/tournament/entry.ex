defmodule Tournament.Entry do
  defstruct [:team, wins: 0, losses: 0, draws: 0, points: 0, matches: 0]

  @type t() :: %__MODULE__{
          team: String.t(),
          wins: integer(),
          losses: integer(),
          draws: integer(),
          points: integer(),
          matches: integer()
        }

  @spec new(String.t()) :: t()
  def new(team) do
    %__MODULE__{team: team}
  end

  @spec add_win(t()) :: t()
  def add_win(%__MODULE__{wins: wins, points: points, matches: matches} = entry) do
    %__MODULE__{entry | wins: wins + 1, points: points + 3, matches: matches + 1}
  end

  @spec add_loss(t()) :: t()
  def add_loss(%__MODULE__{losses: losses, matches: matches} = entry) do
    %__MODULE__{entry | losses: losses + 1, matches: matches + 1}
  end

  @spec add_draw(t()) :: t()
  def add_draw(%__MODULE__{draws: draws, points: points, matches: matches} = entry) do
    %__MODULE__{entry | draws: draws + 1, points: points + 1, matches: matches + 1}
  end

  defimpl String.Chars do
    alias Tournament.Entry

    defp pad_int(x) do
      x
      |> Kernel.to_string()
      |> String.pad_leading(2)
    end

    def to_string(%Entry{
          team: team,
          matches: matches,
          wins: wins,
          draws: draws,
          losses: losses,
          points: points
        }) do
      [
        String.pad_trailing(team, 30),
        pad_int(matches),
        pad_int(wins),
        pad_int(draws),
        pad_int(losses),
        pad_int(points)
      ]
      |> Enum.join(" | ")
    end
  end
end

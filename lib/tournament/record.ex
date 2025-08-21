defmodule Tournament.Record do
  defstruct scores: %{}

  alias Tournament.Entry

  @type scores() :: %{String.t() => Entry.t()}
  @type t() :: %__MODULE__{scores: scores()}

  @spec new() :: t()
  def new() do
    %__MODULE__{}
  end

  @spec add_win(t(), String.t()) :: t()
  def add_win(%__MODULE__{scores: scores}, team) do
    %__MODULE__{
      scores: Map.update(scores, team, Entry.new(team) |> Entry.add_win(), &Entry.add_win/1)
    }
  end

  @spec add_draw(t(), String.t()) :: t()
  def add_draw(%__MODULE__{scores: scores}, team) do
    %__MODULE__{
      scores: Map.update(scores, team, Entry.new(team) |> Entry.add_draw(), &Entry.add_draw/1)
    }
  end

  @spec add_loss(t(), String.t()) :: t()
  def add_loss(%__MODULE__{scores: scores}, team) do
    %__MODULE__{
      scores: Map.update(scores, team, Entry.new(team) |> Entry.add_loss(), &Entry.add_loss/1)
    }
  end

  defimpl String.Chars do
    alias Tournament.Record
    alias Tournament.Entry

    @header "Team                           | MP |  W |  D |  L |  P"

    def to_string(%Record{scores: scores}) do
      lines =
        scores
        |> Enum.sort_by(fn {_key, %Entry{points: points}} -> points end, :desc)
        |> Enum.map(fn {_key, entry} -> Kernel.to_string(entry) end)

      Enum.join([@header | lines], "\n")
    end
  end
end

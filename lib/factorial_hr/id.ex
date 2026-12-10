defmodule FactorialHR.ID do
  @moduledoc """
  Factorial resource identifiers.

  Since API version `2026-07-01` Factorial sends and expects every resource
  identifier as a string, and new identifiers no longer fit standard integer
  ranges. Factorial asks clients to treat them as opaque strings: never cast
  them to integers, compare them numerically or do arithmetic on them.

  See <https://apidoc.factorialhr.com/changelog/string-migration-of-resource-identifiers>.
  """

  @type t :: String.t()

  @doc """
  Returns `id` as Factorial's opaque string identifier.

  Integers from callers still holding pre-2026-07-01 values become their
  decimal string, so `42` and `"42"` name the same resource. Surrounding
  whitespace is trimmed. `nil` and blank strings return `nil`; any other value
  returns `:error`.

      iex> FactorialHR.ID.normalize(42)
      "42"

      iex> FactorialHR.ID.normalize("36893488147419100")
      "36893488147419100"

      iex> FactorialHR.ID.normalize(" ")
      nil
  """
  @spec normalize(term()) :: t() | nil | :error
  def normalize(id) when is_integer(id), do: Integer.to_string(id)
  def normalize(nil), do: nil

  def normalize(id) when is_binary(id) do
    case String.trim(id) do
      "" -> nil
      trimmed -> trimmed
    end
  end

  def normalize(_id), do: :error

  @doc """
  Reads an identifier from a payload value: `normalize/1`, with `nil` for
  anything that is not an identifier.

      iex> FactorialHR.ID.cast(36_893_488_147_419_100)
      "36893488147419100"

      iex> FactorialHR.ID.cast(%{})
      nil
  """
  @spec cast(term()) :: t() | nil
  def cast(id) do
    case normalize(id) do
      :error -> nil
      id -> id
    end
  end

  @doc """
  Normalizes a list of identifiers with `normalize/1`.

  Returns `{:ok, ids}` when every element is a present identifier and
  `:error` otherwise.

      iex> FactorialHR.ID.normalize_list([1, "2"])
      {:ok, ["1", "2"]}

      iex> FactorialHR.ID.normalize_list([1, nil])
      :error
  """
  @spec normalize_list(term()) :: {:ok, [t()]} | :error
  def normalize_list(ids) when is_list(ids) do
    ids
    |> Enum.reduce_while({:ok, []}, fn id, {:ok, acc} ->
      case normalize(id) do
        id when is_binary(id) -> {:cont, {:ok, [id | acc]}}
        _missing_or_invalid -> {:halt, :error}
      end
    end)
    |> case do
      {:ok, normalized} -> {:ok, Enum.reverse(normalized)}
      :error -> :error
    end
  end

  def normalize_list(_ids), do: :error
end

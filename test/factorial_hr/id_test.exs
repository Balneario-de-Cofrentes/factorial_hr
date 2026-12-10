defmodule FactorialHR.IDTest do
  use ExUnit.Case, async: true

  alias FactorialHR.ID

  doctest ID

  test "keeps ids beyond 64-bit integer range unchanged" do
    assert ID.normalize("18446744073709551616") == "18446744073709551616"
  end

  test "rejects values that are not ids" do
    assert ID.normalize(1.5) == :error
    assert ID.normalize(%{}) == :error
    assert ID.normalize_list(["1", 1.5]) == :error
    assert ID.normalize_list("1") == :error
  end
end

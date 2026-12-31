defmodule Islands.PlayerIDTest do
  use ExUnit.Case, async: true

  import Islands.PlayerID

  doctest Islands.PlayerID

  describe "is_player_id/1" do
    test "returns true for valid player IDs" do
      assert is_player_id(:player1)
      assert is_player_id(:player2)
    end

    test "returns false for invalid values" do
      refute is_player_id(:player3)
      refute is_player_id(nil)
      refute is_player_id("player1")
      refute is_player_id(1)
    end

    test "works inside a function guard clause" do
      check = fn
        id when is_player_id(id) -> :valid
        _ -> :invalid
      end

      assert check.(:player1) == :valid
      assert check.(:player2) == :valid
      assert check.(:other) == :invalid
    end
  end
end

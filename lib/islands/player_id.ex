# ┌───────────────────────────────────────────────────────────────────────┐
# │ Inspired by the book "Functional Web Development" by Lance Halvorsen. │
# └───────────────────────────────────────────────────────────────────────┘
defmodule Islands.PlayerID do
  @moduledoc """
  Defines the player ID type and guard for the _Game of Islands_.

  *Inspired by the book [Functional Web Development with Elixir, OTP, and Phoenix](https://pragprog.com/titles/lhelph/functional-web-development-with-elixir-otp-and-phoenix/) by Lance Halvorsen.*
  """

  @typedoc "Player ID for the Game of Islands"
  @type t :: :player1 | :player2

  @doc """
  Returns `true` if `id` is a valid player ID.

  ## Examples

      iex> import Islands.PlayerID
      iex> is_player_id(:player1)
      true
      iex> is_player_id(:player3)
      false
  """
  defguard is_player_id(id) when id in [:player1, :player2]
end

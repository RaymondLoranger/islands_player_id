# Islands Player ID

Defines the player ID type and guard for the _Game of Islands_.

*Inspired by the book [Functional Web Development with Elixir, OTP, and Phoenix](https://pragprog.com/titles/lhelph/functional-web-development-with-elixir-otp-and-phoenix/) by Lance Halvorsen.*

## Installation

Add `islands_player_id` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:islands_player_id, "~> 0.1.31"}
  ]
end
```

## Usage

Here is how to use `t()` in typespecs and `is_player_id/1` in guard clauses:

```elixir
defmodule MyGame do
  import Islands.PlayerID
  alias Islands.PlayerID

  @spec turn(PlayerID.t()) :: :ok
  def turn(player_id) when is_player_id(player_id) do
    # ...
  end
end
```

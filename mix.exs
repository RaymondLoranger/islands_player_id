defmodule Islands.PlayerID.MixProject do
  use Mix.Project

  def project do
    [
      app: :islands_player_id,
      version: "0.1.32",
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      name: "Islands Player ID",
      source_url: source_url(),
      description: description(),
      package: package(),
      deps: deps(),
      docs: docs()
    ]
  end

  defp docs do
    [
      main: "readme",
      extras: ["README.md"]
    ]
  end

  defp source_url do
    "https://github.com/RaymondLoranger/islands_player_id"
  end

  defp description do
    "Defines the player ID type and guard for the Game of Islands."
  end

  defp package do
    [
      files: ["lib", "mix.exs", "README*"],
      maintainers: ["Raymond Loranger"],
      licenses: ["MIT"],
      links: %{"GitHub" => source_url()}
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:dialyxir, "~> 1.0", only: :dev, runtime: false},
      {:ex_doc, "~> 0.40", only: :dev, runtime: false}
    ]
  end
end

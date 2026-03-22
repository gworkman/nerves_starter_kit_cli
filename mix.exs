defmodule NSK.MixProject do
  use Mix.Project

  def project do
    [
      app: :nerves_starter_kit,
      version: "0.1.0",
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      aliases: [
        tidewave:
          "run --no-halt -e 'Agent.start(fn -> Bandit.start_link(plug: Tidewave, port: 4000) end)'"
      ],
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
      {:bandit, "~> 1.0", only: :dev},
      {:tidewave, "~> 0.4", only: :dev},
      {:sunxi, "~> 0.1.0"},
      {:nerves_discovery, "~> 0.1.0"},
      {:term_ui, "~> 0.2.0"}
    ]
  end
end

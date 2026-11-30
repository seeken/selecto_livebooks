defmodule SelectoLivebooks.MixProject do
  use Mix.Project

  @pins_file Path.join(__DIR__, "livebooks/support/dependency_pins.exs")
  @external_resource @pins_file
  @pins @pins_file |> Code.eval_file() |> elem(0)

  def project do
    [
      app: :selecto_livebooks,
      version: "0.1.0",
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      aliases: aliases(),
      deps: deps()
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {SelectoLivebooks.Application, []}
    ]
  end

  defp deps do
    [
      {:ecto_sql, "~> 3.12"},
      {:postgrex, ">= 0.17.0"},
      selecto_dep(),
      selecto_db_postgresql_dep(),
      selecto_components_dep(),
      selecto_templates_dep(),
      {:jason, "~> 1.4"},
      {:decimal, "~> 3.1 and >= 3.1.2"}
    ]
  end

  defp selecto_dep do
    case System.get_env("SELECTO_LIVE_SELECTO_PATH") do
      path when is_binary(path) and path != "" ->
        {:selecto, path: Path.expand(path), override: true}

      _ ->
        ecosystem_dep(:selecto, "selecto", ref: @pins.selecto[:ref], override: true)
    end
  end

  defp selecto_db_postgresql_dep do
    case System.get_env("SELECTO_LIVE_SELECTO_DB_POSTGRESQL_PATH") do
      path when is_binary(path) and path != "" ->
        {:selecto_db_postgresql, path: Path.expand(path), override: true}

      _ ->
        ecosystem_dep(:selecto_db_postgresql, "selecto_db_postgresql",
          ref: @pins.selecto_db_postgresql[:ref],
          override: true
        )
    end
  end

  defp selecto_templates_dep do
    ecosystem_dep(:selecto_templates, "selecto_templates",
      ref: @pins.selecto_templates[:ref],
      override: true,
      only: :test
    )
  end

  defp selecto_components_dep do
    {:selecto_components,
     dependency_source(
       "SELECTO_LIVE_SELECTO_COMPONENTS_PATH",
       "../selecto_components",
       @pins.selecto_components[:git],
       @pins.selecto_components[:ref]
     ) ++ [override: true, only: :test]}
  end

  defp dependency_source(path_env, sibling_path, git, ref) do
    case System.get_env(path_env) do
      path when is_binary(path) and path != "" ->
        [path: Path.expand(path)]

      _ ->
        path = Path.expand(sibling_path, __DIR__)

        if use_local_ecosystem?() and File.dir?(path) do
          [path: path]
        else
          [git: git, ref: ref]
        end
    end
  end

  defp use_local_ecosystem? do
    case System.get_env("SELECTO_ECOSYSTEM_USE_LOCAL") do
      value when value in ["1", "true", "TRUE", "yes", "YES", "on", "ON"] -> true
      value when value in ["0", "false", "FALSE", "no", "NO", "off", "OFF"] -> false
      _ -> File.dir?(Path.expand("../selecto", __DIR__))
    end
  end

  defp aliases do
    [
      setup: ["deps.get", "ecto.setup"],
      "ecto.setup": ["ecto.create", "ecto.migrate", "run priv/repo/seeds.exs"],
      "ecto.reset": ["ecto.drop", "ecto.setup"]
    ]
  end

  # --- Selecto ecosystem dependency resolution -------------------------------
  # Resolves a sibling Selecto package from a local checkout when one is
  # available and from its pinned GitHub commit otherwise.
  #
  #   SELECTO_LIVE_<SIBLING>       path to a checkout, overriding discovery
  #   SELECTO_ECOSYSTEM_USE_LOCAL  1/true forces siblings, 0/false forces git
  #   SELECTO_ECOSYSTEM_GIT_URL    "ssh" fetches over SSH instead of HTTPS
  #
  # A mix.exs cannot depend on a package to compute its own deps, so this block
  # is duplicated verbatim across the Selecto repos. Keep the copies identical.
  defp ecosystem_dep(name, sibling_name, opts) do
    {ref, dep_opts} = Keyword.pop!(opts, :ref)

    case ecosystem_sibling_path(sibling_name) do
      nil -> {name, Keyword.merge(ecosystem_git_source(sibling_name, ref), dep_opts)}
      path -> {name, Keyword.put(dep_opts, :path, path)}
    end
  end

  defp ecosystem_git_source(sibling_name, ref) do
    case System.get_env("SELECTO_ECOSYSTEM_GIT_URL") do
      value when value in ["ssh", "SSH"] ->
        [git: "git@github.com:seeken/#{sibling_name}.git", ref: ref]

      _value ->
        [github: "seeken/#{sibling_name}", ref: ref]
    end
  end

  defp ecosystem_sibling_path(sibling_name) do
    case System.get_env("SELECTO_LIVE_" <> String.upcase(sibling_name)) do
      path when is_binary(path) and path != "" ->
        Path.expand(path, __DIR__)

      _value ->
        sibling = Path.expand("../#{sibling_name}", __DIR__)

        case System.get_env("SELECTO_ECOSYSTEM_USE_LOCAL") do
          value when value in ["0", "false", "FALSE", "no", "NO", "off", "OFF"] -> nil
          value when value in ["1", "true", "TRUE", "yes", "YES", "on", "ON"] -> sibling
          _value -> if File.dir?(sibling), do: sibling
        end
    end
  end
end

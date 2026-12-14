defmodule SelectoLivebooks.ScientificWorkbooksTest do
  # Database-free checks for the SEL-114 scientific workbooks. Their cells run
  # in the opt-in PostgreSQL gate (test/notebook_execution_test.exs); these
  # tests keep the bootstrap, the fixture hygiene, the lessons each workbook
  # promises and the SQL shapes it relies on in the default suite.
  use ExUnit.Case, async: false

  @repo_root Path.expand("..", __DIR__)
  @livebook_dir Path.join(@repo_root, "livebooks")
  @statistics "selecto_explorer_statistics_workbook.livemd"
  @timeseries "selecto_explorer_timeseries_qc_workbook.livemd"

  setup_all do
    Code.require_file(Path.join(@livebook_dir, "support/bootstrap.exs"))
    :ok
  end

  test "the explorer bootstraps install the analysis stack without the Ecto sample app" do
    explorer = apps(:explorer_deps)
    statistics = apps(:statistics_deps)

    assert explorer == [:selecto, :selecto_db_postgresql, :selecto_explorer, :explorer, :kino]
    assert statistics == explorer ++ [:nx, :scholar]
    refute Enum.any?(statistics, &(&1 in [:ecto, :ecto_sql, :selecto_livebooks]))

    # Notebook-only: the Mix project itself does not depend on the analysis stack.
    project_apps = Enum.map(SelectoLivebooks.MixProject.project()[:deps], &elem(&1, 0))
    refute Enum.any?([:selecto_explorer, :explorer, :nx, :scholar], &(&1 in project_apps))
  end

  test "selecto_explorer follows the pinned snapshot in standalone mode and the sibling locally" do
    {pins, _} = Code.eval_file(Path.join(@livebook_dir, "support/dependency_pins.exs"))
    sibling = Path.expand("../selecto_explorer", @repo_root)

    with_env(
      %{"SELECTO_ECOSYSTEM_USE_LOCAL" => "0", "SELECTO_LIVE_SELECTO_EXPLORER_PATH" => nil},
      fn ->
        assert {:selecto_explorer, options} =
                 apply(SelectoLivebooksNotebookBootstrap, :explorer_dep, [])

        assert Keyword.take(options, [:git, :ref]) == pins.selecto_explorer
        assert options[:git] == "git@github.com:seeken/selecto_explorer.git"
        assert options[:ref] =~ ~r/\A[0-9a-f]{40}\z/
        assert options[:override]
      end
    )

    if File.dir?(sibling) do
      with_env(
        %{"SELECTO_ECOSYSTEM_USE_LOCAL" => "1", "SELECTO_LIVE_SELECTO_EXPLORER_PATH" => nil},
        fn ->
          assert {:selecto_explorer, [path: ^sibling, override: true]} =
                   apply(SelectoLivebooksNotebookBootstrap, :explorer_dep, [])
        end
      )
    end
  end

  test "both workbooks create only session-local relations and close their connection" do
    for workbook <- [@statistics, @timeseries] do
      source = elixir_source(workbook)
      creates = Regex.scan(~r/CREATE\s+(?:OR\s+REPLACE\s+)?(\w+)(?:\s+(\w+))?/i, source)

      assert creates != []

      for [statement, first, second] <- creates do
        assert String.upcase(first) == "TEMP" and String.upcase(second) in ["TABLE", "VIEW"],
               "#{workbook} must create only TEMP tables/views, found #{inspect(statement)}"
      end

      refute source =~ ~r/\b(DROP|TRUNCATE|ALTER)\s+(TABLE|VIEW)\b/i
      refute source =~ ~r/\bsource_schema:\s*"(?!pg_temp")/
      assert source =~ ~s/source_schema: "pg_temp"/
      assert source =~ "Keyword.put(:pool_size, 1)"
      assert source =~ "GenServer.stop(connection)"
    end

    assert elixir_source(@timeseries) =~ "File.rm_rf!(export_dir)"
  end

  test "the statistics workbook keeps its exactness and reproducibility lessons" do
    notebook = File.read!(Path.join(@livebook_dir, @statistics))

    assert notebook =~ "SelectoLivebooksNotebookBootstrap.install_statistics!()"
    assert notebook =~ ~s/{:decimal, 38, 9}/
    assert notebook =~ "coerce_decimals: :f64"
    assert notebook =~ "SelectoExplorer.Aggregations.percentiles"
    assert notebook =~ "pushdown: true"
    assert notebook =~ "pushdown: false"
    assert notebook =~ "method: :disc"
    assert notebook =~ "SelectoExplorer.Aggregations.moving_average"
    assert notebook =~ "Scholar.Linear.LinearRegression.fit"
    assert notebook =~ "Scholar.Linear.RidgeRegression.fit"
    assert notebook =~ "Scholar.Metrics.Regression.r2_score"
    assert notebook =~ ~r/TABLESAMPLE BERNOULLI \(10\) REPEATABLE \(#\{seed\}\)/
    assert notebook =~ "Expected rejection"
    assert notebook =~ "provenance"
  end

  test "the time-series workbook keeps its time-zone and non-finite lessons" do
    notebook = File.read!(Path.join(@livebook_dir, @timeseries))

    assert notebook =~ "SelectoLivebooksNotebookBootstrap.install_explorer!()"
    assert notebook =~ ~s/{:datetime, :microsecond, "Etc\/UTC"}/
    assert notebook =~ ~s/Selecto.timezone(zone)/
    assert notebook =~ "coerce_datetimes: :naive"

    for value <- [
          "'NaN'::float8",
          "'Infinity'::float8",
          "'-Infinity'::float8",
          "WHEN 20 THEN NULL"
        ] do
      assert notebook =~ value
    end

    for mask <- ["Series.is_nan", "Series.is_infinite", "Series.is_finite", "Series.nil_count"] do
      assert notebook =~ mask
    end

    assert notebook =~ "defmodule Welford"
    assert notebook =~ "Selecto.execute_stream(export_query, max_rows: 100)"
    assert notebook =~ "SelectoExplorer.StreamingLoader.stream_to_file"
    assert notebook =~ "Expected rejection"
    assert notebook =~ "TimescaleDB"
  end

  test "the rolling baseline compiles to a finite-only trailing window" do
    max_float = 1.7976931348623157e308
    trailing = [order_by: ["observed_at"], frame: {:rows, {:preceding, 6}, {:preceding, 1}}]

    {sql, params} =
      station_domain()
      |> Selecto.configure!(compile_context())
      |> Selecto.select(["id", "observed_at", "celsius"])
      |> Selecto.filter({"celsius", {:between, -max_float, max_float}})
      |> Selecto.window_function(:avg, ["celsius"], over: trailing, as: "base_mean")
      |> Selecto.window_function(:stddev, ["celsius"], over: trailing, as: "base_sd")
      |> Selecto.order_by(["observed_at"])
      |> Selecto.to_sql()

    assert sql =~
             ~r/STDDEV\(selecto_root\."?celsius"?\) OVER \(ORDER BY selecto_root\."?observed_at"? ASC ROWS BETWEEN 6 PRECEDING AND 1 PRECEDING\)/i

    assert sql =~ ~r/between/i
    assert params == [-max_float, max_float]
  end

  test "a sampled view and the expected-hours grid compile as ordinary governed relations" do
    {sample_sql, []} =
      station_domain("assay_sample")
      |> Selecto.configure!(compile_context())
      |> Selecto.select(["id"])
      |> Selecto.to_sql()

    assert sample_sql =~ ~r/from "?assay_sample"? "?selecto_root"?/i
    refute sample_sql =~ ~r/tablesample/i

    {grid_sql, []} =
      grid_domain()
      |> Selecto.configure!(compile_context())
      |> Selecto.select(["hour", "reading.id", "reading.celsius"])
      |> Selecto.to_sql()

    # Identifiers may be quoted (newer Selecto quotes the keyword "hour").
    assert grid_sql =~
             ~r/left join "?station_readings"? "?reading"? on "?reading"?\."?observed_at"? = selecto_root\."?hour"?/i
  end

  test "the query's zone decides the instants of a daylight-saving day" do
    day_params = fn zone ->
      {_sql, params} =
        grid_domain()
        |> Selecto.configure!(compile_context())
        |> Selecto.timezone(zone)
        |> Selecto.filter({"hour", {:on, "2026-03-08"}})
        |> Selecto.select([{:count, "hour"}])
        |> Selecto.to_sql()

      params
    end

    assert day_params.("America/Denver") == [
             "2026-03-08 07:00:00+00:00",
             "2026-03-09 06:00:00+00:00"
           ]

    assert day_params.("Etc/UTC") == ["2026-03-08 00:00:00+00:00", "2026-03-09 00:00:00+00:00"]
  end

  defp apps(function) do
    SelectoLivebooksNotebookBootstrap |> apply(function, []) |> Enum.map(&elem(&1, 0))
  end

  defp elixir_source(workbook) do
    ~r/^```elixir\s*\n(.*?)^```\s*$/ms
    |> Regex.scan(File.read!(Path.join(@livebook_dir, workbook)), capture: :all_but_first)
    |> Enum.map_join("\n", &hd/1)
  end

  defp station_columns do
    %{
      id: %{type: :integer},
      observed_at: %{type: :utc_datetime_usec},
      celsius: %{type: :float}
    }
  end

  defp station_domain(relation \\ "station_readings") do
    %{
      name: "Station readings",
      source: %{
        source_table: relation,
        source_schema: "pg_temp",
        primary_key: :id,
        fields: [:id, :observed_at, :celsius],
        redact_fields: [],
        columns: station_columns(),
        associations: %{}
      },
      schemas: %{},
      joins: %{}
    }
  end

  defp grid_domain do
    %{
      name: "Expected hours",
      source: %{
        source_table: "qc_hours",
        source_schema: "pg_temp",
        primary_key: :hour,
        fields: [:hour],
        redact_fields: [],
        columns: %{hour: %{type: :utc_datetime_usec}},
        associations: %{
          reading: %{
            queryable: :reading,
            field: :reading,
            owner_key: :hour,
            related_key: :observed_at
          }
        }
      },
      schemas: %{
        reading: %{
          source_table: "station_readings",
          source_schema: "pg_temp",
          primary_key: :id,
          fields: [:id, :observed_at, :celsius],
          redact_fields: [],
          columns: station_columns(),
          associations: %{}
        }
      },
      joins: %{reading: %{type: :left, name: "reading"}}
    }
  end

  defp compile_context do
    Selecto.Runtime.Context.new(SelectoDBPostgreSQL.Adapter, :compile_only)
  end

  defp with_env(changes, fun) do
    previous = Map.new(changes, fn {name, _value} -> {name, System.get_env(name)} end)

    Enum.each(changes, fn
      {name, nil} -> System.delete_env(name)
      {name, value} -> System.put_env(name, value)
    end)

    try do
      fun.()
    after
      Enum.each(previous, fn
        {name, nil} -> System.delete_env(name)
        {name, value} -> System.put_env(name, value)
      end)
    end
  end
end

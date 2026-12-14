# Selecto Livebooks

A runnable learning companion for Selecto, SelectoUpdato, and SelectoComponents.
Start with a short workflow, then use the SQL-operator workbooks as references.
The [common native API workbook](livebooks/selecto_common_native_api_workbook.livemd)
binds an Elixir engine tenant once and verifies writes, actions, transactions,
custom tenant columns and independent write scopes against PostgreSQL.
The native [Perl fluent-write workbook](perl/fluent-writes.md) covers tenant
defaults, SQL previews, domain actions, and PostgreSQL editable rows. Run its
cells with `python3 scripts/run_perl_workbook.py`; it uses the sibling
`selecto-perl` revision pinned in that runner, independently of the Elixir cells.
The [September 2026 relevance review](docs/workbook-review.md) records coverage,
corrections, and what the checks do—and do not—prove.

## Start here

1. [Your first query](livebooks/selecto_first_query_workbook.livemd): a minimal
   domain, explicit runtime, bound parameters, and automatic join selection.
2. [Reusable queries](livebooks/selecto_query_library_workbook.livemd): compose
   segments, projections, orderings, and views; validate saved request intent.
3. [Stable pagination](livebooks/selecto_pagination_workbook.livemd): tie-breakers,
   keyset boundaries, look-ahead rows, and offset drift after an insertion.
4. [Tenant-scoped reads](livebooks/selecto_tenant_reads_workbook.livemd): trusted
   context, missing scope, optional OR filters, and real cross-tenant isolation checks.

The first two need no database. The next two need only an existing PostgreSQL
database; they create deterministic **temporary tables**, not permanent data.

For domain authors and application developers, continue with these new workflows:

1. [Domain actions](livebooks/selecto_actions_workbook.livemd): typed inputs,
   variants, trusted context, phase-specific capabilities, and Components action items.
2. [Guarded action execution](livebooks/selecto_action_execution_workbook.livemd):
   SQL preview, stale readiness, tenant enforcement, and partial bulk rollback.
3. [Co-domain lookups and eligibility](livebooks/selecto_co_domains_workbook.livemd):
   computed predicates, eligible selections, target views, and bounded prefix search.
4. [New domain contracts](livebooks/selecto_domain_contracts_workbook.livemd):
   validation, consumer dependencies, operation/experience registries, and releases.
5. [Lookup choices to writes](livebooks/selecto_choice_membership_workbook.livemd):
   tenant-bound membership revalidation and fail-closed choice-backed updates.
6. [Interactive action forms](livebooks/selecto_action_form_workbook.livemd):
   modal requests, host preview/apply callbacks, reloads, and denial state.
7. [Authorization lifecycle](livebooks/selecto_action_authorization_lifecycle_workbook.livemd):
   phase-bound, identity-bound, expiring, single-use grants.
8. [Nested domain evolution](livebooks/selecto_domain_evolution_workbook.livemd):
   consumer releases and compatible versus breaking relationship changes.
9. [Action observability](livebooks/selecto_action_observability_workbook.livemd):
   structured audit envelopes and committed-outcome persistence boundaries.

The contract, form, authorization, evolution, and observability examples run
without a database. Guarded action execution and co-domain lookup use temporary
PostgreSQL fixtures. Every setup uses the same pinned dependency snapshot.

## New query capabilities in 0.6.0

1. [One domain file for every runtime](livebooks/selecto_one_domain_file_workbook.livemd):
   load the shared JSON orders domain with `Selecto.Domain.load_json/1`, query it
   with a nested `subselect`, and see the tenant scope applied (and required).
2. [Domain synonyms](livebooks/selecto_domain_synonyms_workbook.livemd): resolve
   the words people use to public fields, report ambiguity, withhold hidden and
   internal columns, and refuse colliding vocabulary.
3. [Time-aware queries](livebooks/selecto_time_aware_queries_workbook.livemd):
   `Selecto.as_of/2` and `Selecto.timezone/2` for reproducible date shortcuts and
   calendar periods, including a daylight-saving day.
4. [Ranked full-text search](livebooks/selecto_text_search_ranking_workbook.livemd):
   `Selecto.text_search_rank/3` with the text-search filter and its modes, and
   the PostgreSQL refusal of the MySQL/SQLite JSON rowset helpers.
5. [Paging totals and query plans](livebooks/selecto_paging_totals_and_plans_workbook.livemd):
   exact counts and database-side sums over the same governed query, and
   `explain`/`explain_analyze` for it.

Synonyms need no database; the other four use temporary PostgreSQL tables.

## Scientific and statistical workbooks

These two use [SelectoExplorer](https://github.com/seeken/selecto_explorer)
DataFrames over governed reads, and each check compares a result with an
exact or independent reference:

1. [Statistical analysis and regression](livebooks/selecto_explorer_statistics_workbook.livemd):
   exact `{:decimal, 38, scale}` columns instead of silent `:f64`, exact
   database summary statistics, `SelectoExplorer.Aggregations.percentiles/5`
   and `moving_average/3` pushed down to SQL, Scholar OLS and ridge regression
   checked against closed-form `Decimal` answers, and reproducible
   `TABLESAMPLE BERNOULLI (p) REPEATABLE (seed)` samples with provenance.
2. [Time-series quality control](livebooks/selecto_explorer_timeseries_qc_workbook.livemd):
   time-zone-aware instants and local days across a daylight-saving change,
   missing versus `NULL` versus `NaN` versus `±Infinity`, an expected-hours grid
   and `LAG` gap detection, rolling z-scores over finite readings checked
   against sliding Welford variance, naive-versus-stable variance on a huge
   offset, recorded LOCF filling, and chunked Parquet export that keeps
   decimals and time zones.

Both use temporary PostgreSQL tables (no extensions; TimescaleDB is described,
not required). Their setup cell installs Explorer and, for the regression
workbook, Nx and Scholar.

## Workbook index

**No database** — every Elixir cell is executed by the default test suite:

| Workbook | Use it for |
| --- | --- |
| [First query](livebooks/selecto_first_query_workbook.livemd) | Compile/execute distinction, immutability, automatic joins, parameters |
| [Query library](livebooks/selecto_query_library_workbook.livemd) | Reusable business definitions and typed external parameters |
| [Domain actions](livebooks/selecto_actions_workbook.livemd) | Input variants, capability phases, bulk plans, and UI action metadata |
| [Lookup choices to writes](livebooks/selecto_choice_membership_workbook.livemd) | Current tenant membership proof for selected lookup values |
| [Interactive action forms](livebooks/selecto_action_form_workbook.livemd) | Components modal messages and host preview/apply lifecycle |
| [Authorization lifecycle](livebooks/selecto_action_authorization_lifecycle_workbook.livemd) | Grant binding, replay rejection, and expiry |
| [Action observability](livebooks/selecto_action_observability_workbook.livemd) | Audit envelopes, denial/failure separation, committed outcomes |
| [New domain contracts](livebooks/selecto_domain_contracts_workbook.livemd) | Colocated policy, diagnostics, consumer registries, release fingerprints, schema 2 and field descriptions |
| [Nested domain evolution](livebooks/selecto_domain_evolution_workbook.livemd) | Projection snapshots and relationship compatibility diffs |
| [Strict mode](livebooks/selecto_strict_mode_workbook.livemd) | Governed joins, caller-authored SQL rejection, and what strict mode does not check |
| [Domain extensions](livebooks/selecto_domain_extensions_workbook.livemd) | View DDL compilation, explicit adapters, overlays and drift checks |
| [Components analytics](livebooks/selecto_components_analytics_workbook.livemd) | Shared Aggregate/Graph state, defaults and URL preservation |
| [Bounded verification](livebooks/selecto_verification_workbook.livemd) | Named finite safety models and their proof limits |
| [Domain synonyms](livebooks/selecto_domain_synonyms_workbook.livemd) | Term resolution, ambiguity, hidden/internal/redacted columns, load-time refusals |

**PostgreSQL, isolated fixtures** — fresh-session execution is opt-in:

| Workbook | Use it for |
| --- | --- |
| [Pagination](livebooks/selecto_pagination_workbook.livemd) | Deterministic pages, cursor validation, concurrent insertion example |
| [Tenant reads](livebooks/selecto_tenant_reads_workbook.livemd) | Asserted read-side scope and visibility enforcement |
| [Guarded actions](livebooks/selecto_action_execution_workbook.livemd) | Preview and apply with state guards, tenant scope, and atomic bulk cardinality |
| [Co-domain lookups](livebooks/selecto_co_domains_workbook.livemd) | Scoped target views, prefix search, computed eligibility and NULL behavior |
| [Updato feature tour](livebooks/selecto_updato_feature_tour.livemd) | Governed insert/update/upsert/delete, conformance and rollback |
| [Nested writes](livebooks/selecto_updato_nested_writes_workbook.livemd) | Generated keys, owned-child synchronization and atomic graphs |
| [Common native API](livebooks/selecto_common_native_api_workbook.livemd) | Engine-bound tenant on writes, actions, transactions and independent scopes |
| [One domain file](livebooks/selecto_one_domain_file_workbook.livemd) | Shared JSON domain, nested subselect, optional versus required tenant scope |
| [Time-aware queries](livebooks/selecto_time_aware_queries_workbook.livemd) | `as_of` clocks, timezones, DST-length days and refused clocks |
| [Ranked full-text search](livebooks/selecto_text_search_ranking_workbook.livemd) | Rank plus filter, ordering by the rank alias, configurations, query modes and refusals |
| [Paging totals and plans](livebooks/selecto_paging_totals_and_plans_workbook.livemd) | Counts and sums over the page query, join multiplication, EXPLAIN |
| [Statistical analysis and regression](livebooks/selecto_explorer_statistics_workbook.livemd) | Exact decimals in Explorer, SQL percentiles and moving averages, Scholar regression against exact references, seeded `TABLESAMPLE` |
| [Time-series quality control](livebooks/selecto_explorer_timeseries_qc_workbook.livemd) | Time zones and DST days, NULL/NaN/±Inf triage, gap detection, rolling z-scores and Welford, streamed Parquet |

**Seeded PostgreSQL reference track** — run `mix setup` in a disposable database:

| Workbook | Use it for |
| --- | --- |
| [Complete guide](livebooks/selecto_guide_examples.livemd) | The broad 42-section reference tour |
| [Selections, subselects, retargets](livebooks/selecto_selection_shapes_subselects_retargets.livemd) | Flat rows vs nested collections; avoid accidental row multiplication |
| [Filtering](livebooks/selecto_filtering_system_workbook.livemd) | Typed predicates, boolean composition, subqueries and result comparisons |
| [Group-by and aggregates](livebooks/selecto_group_by_aggregates_workbook.livemd) | Reporting grain, totals, HAVING, ROLLUP/CUBE |
| [CTEs](livebooks/selecto_ctes_workbook.livemd) | Reusable subqueries, recursive trees and composition |
| [Other joins](livebooks/selecto_other_joins_workbook.livemd) | Parameterized, dynamic and subquery joins; advanced reference |
| [Domain join types](livebooks/selecto_domain_join_types_workbook.livemd) | OLAP/hierarchy markers; metadata previews vs executable queries |
| [Set operations](livebooks/selecto_set_operations_workbook.livemd) | UNION/INTERSECT/EXCEPT, duplicate semantics and bound parameters |
| [Window functions](livebooks/selecto_window_functions_workbook.livemd) | Ranking, running totals, frames and partitioned analytics |
| [JSON operations](livebooks/selecto_json_operations_workbook.livemd) | PostgreSQL JSON paths, extraction and reporting |
| [Arrays, UNNEST, LATERAL](livebooks/selecto_array_unnest_lateral_workbook.livemd) | Collection expansion and preserving unmatched parents |
| [CASE expressions](livebooks/selecto_case_expressions_workbook.livemd) | Business buckets, nullable values and conditional priority |
| [VALUES lookups](livebooks/selecto_values_lookup_workbook.livemd) | Small inline lookup relations and plan inspection |
| [Output formats and execution](livebooks/selecto_output_formats_execution_workbook.livemd) | Result shapes, exports, stream contracts, read deadlines and measurement caveats |

All 46 notebooks receive syntax/integrity checks. The seeded execution gate also
runs all 14 reference notebooks and rejects known unexpected-error markers.
Exploratory cells and intentionally printed negative cases are not exhaustive
correctness proofs; the new workflows additionally assert concrete outcomes.

## Run a notebook

Use the workspace's Mise toolchain (or a compatible Elixir runtime; verified
with Elixir 1.20) and Livebook. From this repository:

```bash
mise exec -- mix deps.get
livebook server
```

Open a notebook under `livebooks/` and run top to bottom. The setup cell installs
its dependencies in the Livebook runtime. Database-free notebooks do not need
`mix setup`. First-time dependency installation may require network access.

For database-backed notebooks, start Livebook with the database environment:

```bash
SELECTO_LIVEBOOKS_DB=selecto_livebooks_dev \
SELECTO_LIVEBOOKS_DB_HOST=localhost \
SELECTO_LIVEBOOKS_DB_PORT=5432 \
  livebook server
```

Also set `SELECTO_LIVEBOOKS_DB_USER` and `SELECTO_LIVEBOOKS_DB_PASS` as needed.
Configure the same environment for `mix setup` when using the seeded track.

**Use a disposable example database.** `mix setup` runs migrations and the seed
script deletes/replaces data in the sample tables. Several advanced reference
cells alter fixture data, define functions, or write exports. Do not point them
at production. The pagination/tenant/action/lookup workflows only use session-local temporary
tables; closing their Postgrex connection drops those fixtures.

## Verification

Default: no database startup or database-creation side effect. Parses every
notebook, runs focused API regressions, and executes all 14 database-free
workbooks cell by cell in fresh Elixir VMs:

```bash
mise exec -- env SELECTO_ECOSYSTEM_USE_LOCAL=1 mix test
```

Live gate: point it at an **existing disposable** PostgreSQL database. No sample
migrations/seeds are required for these thirteen workbooks:

```bash
mise exec -- env SELECTO_ECOSYSTEM_USE_LOCAL=1 \
  SELECTO_LIVEBOOKS_DB=selecto_livebooks_dev \
  SELECTO_LIVEBOOKS_DB_PORT=5432 \
  mix test --include postgres test/notebook_execution_test.exs
```

For local runs, prefer the ephemeral RAM-disk PostgreSQL managed by `mise`
(`fsync`, `synchronous_commit` and `full_page_writes` off; the data directory
lives on a RAM disk and is destroyed on stop):

```bash
mise run pg:ram:start
mise run test:postgres                       # the isolated-fixture gate above
mise run notebook:postgres livebooks/selecto_explorer_statistics_workbook.livemd
mise run pg:ram:stop
mise run pg:ram:status                       # STOPPED, no leftover RAM mounts
```

`mise run test` is the default gate, and `mise run test:pinned` runs it
against the pinned dependency snapshot instead of sibling checkouts (in a
separate `tmp/pinned` build). Set `SELECTO_ECOSYSTEM_USE_LOCAL=0` for the
PostgreSQL tasks to do the same.

Seeded reference gate: first initialize a **disposable** database with `mix setup`
using the same environment. These 14 notebooks can modify fixture data and write
exports, so this gate is separate from both default tests and isolated fixtures:

```bash
mise exec -- env SELECTO_ECOSYSTEM_USE_LOCAL=1 \
  SELECTO_LIVEBOOKS_DB=selecto_livebooks_dev \
  SELECTO_LIVEBOOKS_DB_PORT=5432 \
  mix test --include seeded test/notebook_seeded_execution_test.exs
```

Run one workbook with the maintained runner:

```bash
mise exec -- elixir scripts/verify_notebook.exs livebooks/selecto_first_query_workbook.livemd
```

The runner preserves bindings, aliases, and imports between cells, identifies
the failing cell, and exits nonzero for uncaught failures. Assertions in the
new workflows check concrete results and negative cases, not just SQL text.

## Dependency policy

- [One dependency snapshot](livebooks/support/dependency_pins.exs) supplies the
  same immutable published Git revisions to the app and notebook bootstrap.
- Sibling checkouts are preferred in this workspace. Use
  `SELECTO_ECOSYSTEM_USE_LOCAL=0` to test standalone pinned dependencies;
  Git mode uses SSH and requires GitHub access.
- Existing `SELECTO_LIVE_SELECTO_PATH`,
  `SELECTO_LIVE_SELECTO_DB_POSTGRESQL_PATH`,
  `SELECTO_LIVE_SELECTO_COMPONENTS_PATH` and
  `SELECTO_LIVE_SELECTO_EXPLORER_PATH` overrides remain supported.
- `selecto_explorer`, Explorer, Nx and Scholar are notebook-only
  dependencies (`install_explorer!/0`, `install_statistics!/0`); the Mix
  project does not depend on them.
- Core/strict/workflow examples use explicit `Selecto.Runtime.Context` values.
  The database fixtures use Postgrex directly; Ecto belongs only to the shared
  seeded sample app, not to the Selecto query-building requirement.
- This is a checked-in runtime snapshot, not a claim that all these revisions
  are available as Hex releases.

## Structure and dataset

`livebooks/` contains notebooks and shared bootstrap/fixtures. `config/`,
`lib/`, and `priv/` contain the optional seeded app. `scripts/` and `test/`
hold the executable gates; `mise.toml` names the repeatable tasks.

The seeded e-commerce model covers categories, suppliers, products, tags,
customers, orders, order items, hierarchical employees, and reviews.

- [.NET common native API workbook](livebooks/selecto_dotnet_common_native_api_workbook.livemd): executable C# sample, SQL, inherited scope, actions and transaction rollback.
- [JVM common native API workbook](livebooks/selecto_jvm_common_native_api_workbook.livemd): executable Java sample, native Kotlin/Scala maps, SQL, inherited actions and transaction rollback.
- [Ruby common native API workbook](livebooks/selecto_ruby_common_native_api_workbook.livemd): executable native hash domain, SQL, inherited actions and transaction rollback.
- [JavaScript and TypeScript common native API workbook](livebooks/selecto_typescript_common_native_api_workbook.livemd): executable native domain, SQL, inherited actions and transaction rollback.
- [Python common native API workbook](livebooks/selecto_python_common_native_api_workbook.livemd): executable native domain, SQL, inherited actions and transaction rollback.

The remaining runtime migration and its explicit native/remote/compiler capability boundaries are documented in [Book Appendix W](https://github.com/seeken/selecto_book/blob/master/book/appendices/w-remaining-common-native-api.md). Native runtime regression fixtures are linked from each runtime README; these are not additional executable Livebook kernels.

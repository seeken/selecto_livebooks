# Livebook relevance review — September 2026

The September review now covers 33 notebooks, with a dedicated action and
domain-contract learning path. The December addendum below adds two
scientific workbooks (46 notebooks in the index).

## December 13: scientific and statistical hygiene (SEL-114)

Two temporary-table PostgreSQL workbooks teach analysis over SelectoExplorer
DataFrames, where silent precision loss and silent value coercion do the most
damage:

| Workbook | Executable boundary |
| --- | --- |
| `selecto_explorer_statistics_workbook.livemd` | `numeric` columns arrive as `{:decimal, 38, scale}` and round-trip exactly; `coerce_decimals: :f64` visibly loses nano-units; exact SQL `avg`/`stddev_samp`/`var_samp`; `percentiles/5` agrees between forced SQL pushdown and memory, and refuses `LIMIT` with `pushdown: true`; SQL and in-memory moving averages agree; Scholar OLS matches closed-form `Decimal` coefficients on a balanced design; ridge shrinks monotonically; a seeded `TABLESAMPLE` view returns identical rows on re-read, different rows for another seed, a binomially plausible size, and a full-model estimate near the full-data coefficient. |
| `selecto_explorer_timeseries_qc_workbook.livemd` | UTC instants survive into a zone-aware series; Denver display skips local 02:xx; `Selecto.timezone/2` gives 24/23/24-hour days; missing, `NULL`, `NaN`, `+Inf`, `-Inf` and finite slots are classified distinctly; `NaN` poisons SQL aggregates and sorts above numbers, with `NULL`s first in descending order; SelectoExplorer refuses `:NaN` floats rather than nulling them; an explicit boundary mapping keeps three Explorer masks distinct; finite-only rolling baselines match sliding Welford; the naive variance formula fails where Welford, PostgreSQL float8 and exact `numeric` agree; LOCF filling is recorded; a cursor stream is written as three Parquet chunks that keep `decimal(38, 9)` and UTC. |

Two upstream gaps are recorded where they occur rather than worked around
silently. `SelectoExplorer.StreamingLoader` expects `{row, columns, aliases}`
stream elements, but the pinned PostgreSQL stream yields
`{{row, columns}, [], aliases}`, so the QC workbook writes the chunks with
public pieces and records the loader's behaviour. Separately, the in-memory
path of `percentiles/5` needs the query to select the column. Selecto has no
`TABLESAMPLE` clause, so the sample is a session-local view that governed
queries read. These workbooks do not exercise TimescaleDB, measure memory,
or claim `REPEATABLE` samples survive table changes or PostgreSQL upgrades.

## September 5: application boundary follow-through

Five database-free workbooks close the next practical gaps exposed by the
action/domain track:

| Workbook | Executable boundary |
| --- | --- |
| `selecto_choice_membership_workbook.livemd` | Carries an untrusted lookup value into a typed update; proves the membership resolver receives tenant/filter/record context; rejects missing proof and a stale/cross-tenant value. |
| `selecto_action_form_workbook.livemd` | Exercises Components action normalization, variant inputs, modal request emission, host preview/apply authorization, reload metadata, and denial state without claiming browser rendering. |
| `selecto_action_authorization_lifecycle_workbook.livemd` | Issues a phase-bound grant, consumes it once, rejects replay and altered plans, and expires an unused grant. |
| `selecto_domain_evolution_workbook.livemd` | Builds deterministic consumer releases and classifies expanded bounds as compatible and narrowed modes/bounds as breaking. |
| `selecto_action_observability_workbook.livemd` | Passes a declared audit envelope through preview/execute and records only a simulated committed outcome, distinguishing policy denial and adapter failure. |

These examples deliberately keep host responsibilities visible. Lookup labels
are not mutation proof, modal events do not execute writes, authorization grants
are not durable tokens, relationship diffs do not version ordinary fields, and
an audit envelope is not automatic persistence. The database-free execution
gate now covers 13 notebooks; the PostgreSQL fixture and seeded counts remain
six and 14 respectively.

## September 4: actions and newer domain features

The four new workbooks target implemented APIs in the shared dependency snapshot:

| Workbook | What the reader builds and checks |
| --- | --- |
| `selecto_actions_workbook.livemd` | Named approval/review actions, typed discriminators, required variant inputs, trusted context, opaque plans, preview/apply capability decisions, Components presentation, and concrete bulk cardinality. |
| `selecto_action_execution_workbook.livemd` | A host execution adapter with a native Postgrex connection; preview without writes, authorization rejection, successful transition, repeat/stale/NULL/other-tenant rejection, and rollback when one of two bulk rows matches. |
| `selecto_co_domains_workbook.livemd` | SQL-computed eligibility, hidden selection fields, NULL/missing eligibility, a target-owned lookup view, tenant and active-row filtering, bound prefix search, and invalid/projection-mismatch cases. |
| `selecto_domain_contracts_workbook.livemd` | Colocated write normalization, diagnostic categories, consumer projections, canonical dependency/operation/experience registries, invalid shapes and computed cycles, and deterministic consumer releases. |

All four share the established bootstrap; a small action fixture supplies a
complete domain and five synthetic temporary rows. The two database-free
notebooks are added to the default execution gate, and the other two to the
temporary-table PostgreSQL gate. The index now contains eight database-free,
six temporary-fixture, and 14 seeded reference notebooks.

Important boundaries are demonstrated where they matter: `internal: true` is
a UI hint, lookup results do not authorize a selected value, a capability preview
does not grant later execution, and action guards run in the mutation predicate.
Consumer registry validation checks declaration shapes; it does not discover
providers, render experiences, or certify deployed operation implementations.
The runtime `tenant_required` key remains classified as unknown by the section
registry; the contract notebook explicitly shows that compatibility diagnostic.

The new work does not claim that grouped/co-domain action-input controls have
been implemented in LiveView, or that audit metadata automatically persists an
audit event. The host execution example passes authorization context through
unchanged and leaves authentication, confirmation UI, and audit storage with
the host application.

Verification for these additions used Elixir 1.20 and an isolated PostgreSQL
18.6 cluster. The local default suite passed 33 checks with the database port
deliberately unreachable; the local live gate executed all six temporary-table
notebooks successfully. The new action execution notebook was also rerun after
tightening its cardinality-error assertions. With published dependencies,
`mix deps.get --check-locked` succeeded and `mix test --include postgres` passed
34 checks with the seeded gate excluded. All four additions therefore executed
in both dependency modes. Formatting and whitespace checks passed. The unchanged
14 seeded references were parsed but not re-executed during this addition;
their earlier execution evidence is recorded separately below.

## Audience and decisions

The original 20 workbooks have broad SQL-feature coverage. The main gap was
an approachable path from a domain to an application query, not another SQL
operator catalog. Retain the reference material, but stop presenting the
3,000-plus-line complete guide as the first required exercise.

This review inspected the index, section inventory, setup paths, query helpers,
and implementations, then executed every Elixir cell in all 24 notebooks.
This is not a claim about every database version or rendered Livebook UI.

## Existing workbook inventory

| Original workbook | Relevance and disposition |
| --- | --- |
| `selecto_guide_examples.livemd` | Useful broad reference; link to the short starting path, correct the tour outline, add a unique pagination tie-breaker. Replace the ambiguous untyped `generate_series` call with a table function exposing real named columns. |
| `selecto_selection_shapes_subselects_retargets.livemd` | High-value application material: distinguish flat fan-out from nested collections and target-root filtering. Retain prominently. |
| `selecto_updato_feature_tour.livemd` | Retain: trusted context, declared writes, upsert policy and real rollback checks; keep the live gate. |
| `selecto_updato_nested_writes_workbook.livemd` | Retain: generated ownership keys, atomic graphs and owned-set synchronization; keep separate from reads. |
| `selecto_strict_mode_workbook.livemd` | Retain as a safety prerequisite for externally driven queries; execute without a database and describe the runtime accurately. |
| `selecto_verification_workbook.livemd` | Retain for maintainers and assurance work, not beginner onboarding. Move the non-connecting models into the default executable gate. Preserve bounded-proof limits. |
| `selecto_components_analytics_workbook.livemd` | Retain for UI authors; compile/state examples do not constitute a rendered LiveView test. Execute the cells in the default gate. |
| `selecto_domain_extensions_workbook.livemd` | Retain for domain authors; remove unnecessary Repo startup, repair explicit view-adapter/refresh APIs and materialized-view index guidance. Compile DDL, never publish it in the notebook. |
| `selecto_filtering_system_workbook.livemd` | Core reference. Align the reference answer with the stated challenge; replace row-count similarity with column and duplicate-aware comparison. Assert the matching answer and reject equal-count, different-multiplicity rows. |
| `selecto_group_by_aggregates_workbook.livemd` | Retain: reporting grain, aggregate filters and subtotal rows are broadly useful. PostgreSQL-specific ROLLUP notes are not cross-backend guarantees. |
| `selecto_ctes_workbook.livemd` | Retain as advanced composition/recursion reference. Tiny-dataset EXPLAIN comparisons are diagnostic examples, not performance rankings. |
| `selecto_other_joins_workbook.livemd` | Retain as advanced reference; dynamic join authoring must not obscure the normal automatic, domain-declared join path. |
| `selecto_domain_join_types_workbook.livemd` | Retain as specialist reference. Import expression macros before use; the old concatenated runner hid this cell-order bug. Marker inspection is distinct from executing hierarchy queries. |
| `selecto_set_operations_workbook.livemd` | Retain: operand filters, duplicates, parameter numbering and outer composition are common correctness traps. |
| `selecto_window_functions_workbook.livemd` | Retain: ranked analytics, frames and running totals complement ordinary aggregates. |
| `selecto_json_operations_workbook.livemd` | Retain as PostgreSQL-specific reference. Use semantic domain type `:json` for structured paths, proper JSON aggregate selectors, and alias-aware `:maps` output. Compare ordered rows, not just counts. |
| `selecto_array_unnest_lateral_workbook.livemd` | Retain for PostgreSQL collection expansion; pay attention to empty collections and parent row preservation. |
| `selecto_case_expressions_workbook.livemd` | Retain: business buckets, nullable cases and business-priority sorting. |
| `selecto_values_lookup_workbook.livemd` | Retain: small inline lookup relations. Correct EXPLAIN ANALYZE wording: it executes queries, not merely estimates planning cost. |
| `selecto_output_formats_execution_workbook.livemd` | Retain: formats and exports matter. Use a native Postgrex connection for cursor execution, assert streamed rows, close it, and document the pinned nested payload. Explain fetched-result streams and measurement limits. Use unique, exclusive export files. |

No existing workbook is removed. Their runtime/data requirements are now
explicit in the README, alongside direct links and a recommended reading order.

## Added application workflows

| Gap | New workbook | Executable evidence |
| --- | --- | --- |
| Minimal entry point and automatic joins | `selecto_first_query_workbook.livemd` | Root-only SQL has no joins; selection/filter/order activate the needed customer join only; immutable branches and hostile bound values. |
| Reusable query intent | `selecto_query_library_workbook.livemd` | DSL segments/projections/orderings/views, typed parameter casting/rejection, required filters/selections, and saved-request reconstruction. No storage service is implied. |
| Stable page boundaries | `selecto_pagination_workbook.livemd` | Real PostgreSQL ties, first/final/empty pages, look-ahead cursor, input validation, and offset duplication after a controlled insertion. |
| Read-side tenant enforcement | `selecto_tenant_reads_workbook.livemd` | Missing/unapplied/mismatched scope, hidden and other-tenant rows, optional OR/equality predicates, caller SQL rejection, independent tenant queries. |

The live additions use a single Postgrex connection and deterministic temporary
tables. DDL/DML belongs only to fixture setup and the controlled insertion;
the application query examples use Selecto. The final cell closes the session.

## Setup and verification repairs

- The notebook bootstrap and app previously selected different standalone
  revisions (and different PostgreSQL repository owners). One shared file now
  pins published revisions, with a regression checking both consumers.
- Default `mix test` advertised no database requirement while its alias invoked
  `ecto.create`/`ecto.migrate` and the app started a Repo. The alias is removed
  and test configuration disables automatic Repo startup. Database tests are
  explicit and require an existing disposable database.
- Dev setup now honors the same database environment variables as the notebook
  bootstrap, preventing accidental setup against a different database.
- The shared bootstrap's retarget smoke check accidentally passed a runtime
  context where a configured Selecto query was required. Its assignment is fixed.
- The runner now evaluates actual cells sequentially while preserving bindings,
  imports and aliases. It identifies failures by cell; runner tests cover state
  propagation and early failure. Six database-free workbooks run by default;
  four isolated PostgreSQL workbooks run in the opt-in gate. A separate seeded
  gate executes the remaining 14 references and rejects known unexpected-error
  markers, including database `QUERY ERROR` messages caught by notebook helpers.
- New examples assert outcomes. Historical exploratory cells may catch and
  print errors; syntax checks or process completion alone do not certify their
  SQL behavior. Repository tests, finite models, live fixtures, and UI rendering
  remain separate evidence categories.

## Adapter follow-up exposed by the review

The pinned PostgreSQL cursor callback does not handle an Ecto Repo supervisor
as a native connection: enumeration timed out. A real Postgrex connection works,
but the current executor wraps the adapter's `{row, columns}` inside another
`{payload, [], aliases}` tuple. The workbook now shows and tests that shape
explicitly. Normalizing this public contract belongs in the shared executor/
adapter and its cross-adapter tests; this review does not patch those sibling
repositories or claim Ecto cursor support was repaired.

## Verification record

Executed with Elixir 1.20 and PostgreSQL 18.6 (Postgres.app), using a new isolated
cluster and disposable review database. No existing application database was
seeded or changed. Published dependency SHAs were checked against their remotes.

| Check | Result |
| --- | --- |
| Default suite with database port deliberately unreachable | 31 passed, 2 opt-in tests excluded; all six database-free notebooks executed |
| Full suite, sibling dependencies | 33 passed; all 24 notebooks executed |
| Full suite, published Git-pinned dependencies | 33 passed; all 24 notebooks executed |
| Final filtering challenge/assertion refinement | Re-executed successfully in both dependency modes |
| `mix format --check-formatted` and `git diff --check` | Passed |

The full suite means `mix test --include postgres --include seeded`. Its two
opt-in tests run four temporary-fixture and 14 seeded notebooks respectively;
the six database-free notebooks have individual execution tests. The counts
include the repository's API/integrity/runner regressions and one doctest, not
33 separate notebooks. The runner uses fresh VMs and sequential cells; interactive
Kino controls, browser rendering, all SQL semantics, load, and other adapters
remain outside this execution evidence.

## Deliberate boundaries

- Do not add speculative framework, dashboard, federation, or unimplemented
  cross-backend features just to fill the index. The source of truth is the
  checked-in public API and tests.
- Multi-database portability needs adapter-specific execution coverage; these
  live additions validate PostgreSQL only.
- Pagination is an application recipe, not snapshot isolation or a cursor-signing
  service. Tenant tests cover specified cases, not arbitrary host code or all
  possible relationship policies.
- Larger exports, query-plan regressions and high-volume performance need a
  controlled benchmark dataset. Tiny fixtures are for correctness.

## October 4, 2026 governance refresh

The flat-write tour now proves both boundaries: a caller-built adapter command
is refused with `ungoverned_write`, and a host-authored cardinality policy
reaches the adapter through Updato and rolls back a mismatched mutation.
Missing policy is never permission. The notebook keeps all data in temporary
tables and asserts the persisted state after rejection and rollback.
Dependency source revisions and recorded certification profiles are separate;
a notebook pass does not upgrade an adapter's central certificate.

## November 12, 2026 refresh

Strict mode no longer seals the configured domain (certification specification
2.38.0). The strict-mode workbook's tamper cell had kept running but returned
`:unexpectedly_allowed`; it now states what strict mode checks and what it does
not, and every rejection cell asserts its outcome. The domain-contracts workbook
adds a short schema 2 section: a top-level `tenant`, `columns` as the field
list, the computed fingerprint as the domain's identity, and column
descriptions read with `Selecto.Domain.field_description/2`. The other
workbooks still author schema 1 runtime maps, which `Selecto.configure!/3`
consumes. The five native-runtime workbooks were re-executed against each
runtime's current `main` and record those revisions. The Perl workbook
produced identical observations at its pin and at the current selecto-perl
`main`, so its pin is unchanged.

Follow-up the same day: the Perl workbook now authors its domain as schema 2
(a top-level `tenant` with `satisfied_by`, `columns` as the field list, the
action's capability implied). Its setup cell asserts the domain is schema 2 and
not deprecated, and records the computed fingerprint. The domain nested in the
`notes` write relationship is schema 2 as well. At the time selecto-perl
`main` (`edcfb3f`) read a nested relationship domain only in schema 1 form and
refused a schema 2 one with `write_policy_missing`; selecto-perl `c23ec55`
("Nested write-relationship domains may be schema 2") fixed that, and later pin
cascades moved `PIN` and the usage-guide link past it.

## November 14, 2026 refresh

The Perl workbook's `PIN` and usage-guide link are selecto-perl `7802103`, the
current `main`; it carries `c23ec55`, so the schema 2 nested write runs. The
workbook passes at that pin on in-memory SQLite and on PostgreSQL temporary
tables (a RAM-backed server), with no `SELECTO_NOTEBOOK_ALLOW_LOCAL` override.
Its returning section now says the fluent builder compiles to the portable
write intent, Perl's one public write model.

The reusable-queries workbook notes the API rule for segments over withheld
fields (certification specification 3.2, AQ006). The Elixir workbooks run on
`selecto` 0e98d8e and `selecto_db_postgresql` e6b5951, where Updato ships in
`selecto` and the PostgreSQL adapter's generated-SQL guards are gone; no
workbook depended on either. The temporary-table fixtures still resolve
through the session's `search_path`, which searches the temporary schema
first.

## November 20, 2026 refresh

The Elixir workbooks are pinned to `selecto` a882e72 and
`selecto_db_postgresql` 382a911; `selecto_components` stays at 0833378, its
current `main`. All three gates (default, isolated PostgreSQL fixtures, seeded
reference) pass with sibling checkouts at those revisions and with the Git pins,
against a RAM-backed PostgreSQL server.

The PostgreSQL adapter changed how reads run on 2026-11-20: a generated read
with no `timeout:` is one autocommit statement, neither `READ ONLY` nor under a
server `statement_timeout`, and a `timeout:` makes the read a short `READ ONLY`
transaction with a transaction-local server deadline. No workbook depended on
the earlier shape. The output formats and execution workbook gains section 10,
which asserts that a read with a deadline leaves the session's
`statement_timeout` unchanged, and that a one-second host fragment on a
one-connection Postgrex pool ends at a 200 ms deadline with a `:timeout_error`
while the same backend connection serves the next query. Through the Ecto
repository the same read returned the same error, but the repository's checkout
deadline fired at the same 200 ms and dropped the pooled connection; the section
says so rather than asserting a kept connection there.

The three-statement governed writes and the `RETURNING` scope check change no
result a workbook asserts. The typed query dialect extension points and the
SQL Server extraction concern adapter authors and are not taught here.

The Perl workbook's `PIN` and usage-guide link are selecto-perl `4393b40`. Its
setup cell now exports the parsed domain with `contract_json` and asserts that
the export re-parses to the same bytes. Re-run at that pin on 2026-11-21, all
six cells pass on in-memory SQLite and on a RAM-backed PostgreSQL 18, with no
`SELECTO_NOTEBOOK_ALLOW_LOCAL` override.

The .NET, JVM, Python, Ruby and TypeScript common native API workbooks were not
re-verified in this refresh; their recorded native revisions are unchanged.

## November 27, 2026 refresh

The Elixir pins stay at `selecto` 535c2d1, `selecto_db_postgresql` f3b9459
and `selecto_components` 4a00734. The seeded reference gate failed at those
pins: `selecto` b38a07f (2026-11-21) removed the snowflake
`normalization_joins` list, the `materialized_path` and `closure_table`
hierarchy types, `cross_join`, and the raw-SQL `lateral_join` and
`conditional_join` join types, and the guide examples and domain join types
workbooks still configured the first three. Both now build a real snowflake:
order lines read `category` through the `product` dimension, with the
category table joined as a nested join under it. They assert that
`:snowflake_dimension` is native sugar for `:star_dimension` (identical SQL
and metadata), that a `normalization_joins` list and the two removed
hierarchy types refuse at configuration time, and that the adjacency-list
hierarchy still exposes its level and path fields. The domain join types
workbook's "snowflake chains" section was one ordinary customer join and is
renamed for what it is. The query-level `Selecto.lateral_join/5` used by the
arrays workbook is unaffected. All three gates pass with sibling checkouts at
the pins against a RAM-backed PostgreSQL 18.

The five native common API workbooks were re-executed in containers against
each runtime's current `main` (selecto-dotnet e7e5da3, selecto-jvm 6a8925d,
selecto-python ec5584d, selecto-rails f7553e5, selecto-typescript 7ea62cd)
and record those revisions. Their samples are unchanged since the previous
recorded revisions, and the printed SQL and parameters match the prose.

The Perl workbook's `PIN` and usage-guide link are selecto-perl `f93c9b7`.
All six cells pass on in-memory SQLite and on PostgreSQL temporary tables,
with no `SELECTO_NOTEBOOK_ALLOW_LOCAL` override, and the observations are
identical to a run at the previous pin `eded9da`.


## November 30, 2026 native refresh

All five common native API workbooks were executed in Docker against the
current bundled origin heads: .NET `c804fc8`, JVM `42e335c`, Python `aa6b516`,
Ruby `e6eeba8`, and TypeScript `f5ea5dd`. Their two actual Elixir cells inspect
and run each committed native program on in-memory SQLite, asserting scoped
insert/action/readback and refused-callback rollback. Their SQL and parameter
observations match the existing prose. Changes since the previously recorded
native revisions affect only Perl reference-source pins; the programs and
runtime library bytes are unchanged. Their verified-source stamps now name
those actually rerun heads.

The Perl workbook was separately rerun at `selecto-perl` `4027a4e` on SQLite
`:memory:` and RAM-backed PostgreSQL temporary tables, without a local-revision
override. All six cells pass, producing seven and ten observations respectively.
The workbook and runner now pin that actual head, describe loaded-domain
immutability and detached declarations, and use the immutable query's public
`where` method before entering the locked-read builder. Write drafts retain
their local one-execution lifecycle. These teaching runs do not refresh a
central certification profile.


## November 30, 2026 origin refresh

The Perl workbook was rerun at `selecto-perl` `bf054bd` on in-memory SQLite and
RAM-backed PostgreSQL temporary tables. All six cells pass without a local
revision override. The seven SQLite and ten PostgreSQL observations exactly
match the earlier `4027a4e` run. The new public read-only `contract_view` does
not change this workbook's SQL, parameters or stored results. Its runner pin
and source link now name that actually executed head. The other native
workbook stamps retain their earlier executed revisions; their newer commits
only update Perl reference pins.

## December 1, 2026 origin refresh

The Perl workbook was rerun at `selecto-perl` `6e2a708` on in-memory SQLite and
RAM-backed PostgreSQL temporary tables. All six cells pass without a local
revision override. The seven SQLite and ten PostgreSQL observations exactly
match a same-day rerun at `bf054bd`. The newer commits (Explorer over MCP,
legacy-client lanes, telemetry records) do not change this workbook's SQL,
parameters or stored results. Its runner pin and source link now name that
executed head.

## December 12, 2026 evening refresh

The dependency pins are `selecto` `da9aa9b` and `selecto_db_postgresql`
`d72e516`. All three gates pass at those pins on a RAM-backed PostgreSQL 18.6.
The commits since `d58e218` speed up reads, writes and analytics and move
README sections to `docs/`. No workbook cell needed a change.

The five native common API workbooks were run again at .NET `b3b6f2b`, JVM
`2b3f9e4`, Python `227725c`, Ruby `d67d245` and TypeScript `9465025`. Their
programs, parameters and stored rows are unchanged. TypeScript's SQL now leaves
plain lower-case names unquoted. The JVM workbook needs Java 25 and the .NET
workbook needs the .NET 10 SDK. On Java 25 the SQLite driver prints a warning
about native access; it does not affect the result.

The Perl workbook was rerun at `selecto-perl` `dadfe3c` on in-memory SQLite and
PostgreSQL temporary tables. Its seven and ten observations match a run at
`bd807c9`. Its runner pin and source link name the new head.

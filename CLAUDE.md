# CLAUDE.md — Project: `ingenium`

This file provides context for Claude when working on the `ingenium` PostgreSQL
database project via GPTEL, MCP Hub, or Claude Code.  Read this before touching
any SQL or making any schema decisions.

---

## What is `ingenium`?

`ingenium` is a PostgreSQL 18.3 database that models human accomplishment across
the arts and sciences, from 800 BC to 1950 AD.  It is based on Charles Murray's
book **"Human Accomplishment: The Pursuit of Excellence in the Arts and Sciences,
800 B.C. to 1950"** (2003).

The name is Latin for *natural talent, genius, accomplishment* — chosen in the
same spirit as the companion database `tempus` (Latin for *time*).

The long-term goal is to give a working, populated version of this database to
Charles Murray himself.

---

## Broader Vision

### Timelines as a Medium

`ingenium` and `tempus` are both **timeline engines**.  The schema pattern is
intentionally general: a strict hierarchy, margin-of-error columns, bibliography,
narrative, and linking tables.  The same architecture can model any domain a
history buff cares about — military history, scientific revolutions, literary
movements, sports records.  These databases were originally part of the
**Infogalactic.com** project (now defunct, possible revival pending) as
navigable, structured timelines for human knowledge.

What makes `ingenium` compelling is the **cross-cuts** a simple timeline enables.
The Renaissance query alone returns 19 figures across 7 domains — Shakespeare,
Michelangelo, Kepler, Galileo, da Vinci — each result a study in itself.  The
database makes Murray's core insight queryable: that accomplishment clusters in
time, place, and domain in non-random ways.

### Murray's "Western" Music

Murray's "Western" means the classical tradition — Beethoven, Mozart, Bach.
Not Merle Haggard.  This distinction matters when explaining the domain taxonomy
to new contributors.

### Croquet Islands

One planned application is embedding `ingenium` into the **Croquet Microverse**
platform, where an archipelago of islands represents the timeline.  Each island
corresponds to a `st_stream` or `ep_epoch`; users navigate between islands by
time period or domain.  Croquet exposes a JavaScript API; it will consume a REST
or GraphQL layer in front of `ingenium`.  The database does not need to know
about Croquet — keep that boundary clean.

### Murray's Ranking as Living Database Logic

Murray's quantitative inventory method (citation counting + domain normalization)
is embedded in the database itself as views and stored procedures, not left to
application code.  The database answers "who were the top figures in Western
Music?" as a parameterized query.  See the Statistics section below.

---

## Reference Database: `tempus`

`ingenium` was designed by analogy with an existing database called `tempus`,
which models the **Geologic Time Scale** (GTS).  All schema conventions in
`ingenium` are inherited from `tempus`.  When in doubt, follow the `tempus`
pattern.

### Known `tempus` bugs — do not replicate in `ingenium`

- Duplicate `\ir` calls in `initialize_tempus.sql`
- `debug boolean` parameter declared but never wired to `LIMIT 1`
- `sa_` (Stage/Age) level: table created but population commented out
- Subepoch level: noted in design docs with `?_` prefix but no table exists
- `er_end` / `er_start` nullable while their `_moe` columns are `NOT NULL`
- `WITH (OIDS=FALSE)` — dead code since PostgreSQL 12
- Explicit `CREATE SEQUENCE` + `DEFAULT nextval()` — use `GENERATED ALWAYS AS IDENTITY`
- Trailing space bug: `'tempus.er_erathem_era '::regclass`

---

## Schema Conventions

These conventions are **non-negotiable**.

### Naming

| Thing | Convention | Example |
|---|---|---|
| Schema | Latin noun, lowercase | `ingenium` |
| Table | `{prefix}_{full_name}` | `fi_figure`, `do_domain` |
| Column | `{table_prefix}_{descriptor}` | `fi_birth_year`, `do_tr_id` |
| FK column | `{parent_prefix}_id` | `do_tr_id` points to `tr_tradition` |
| Linking table | `{prefix_a}__{prefix_b}` (double underscore) | `fi__do`, `st__pl` |
| Linking columns | just `{prefix}_id` | `fi_id`, `do_id` |
| List tables | `list_{thing}` | `list_bibliography_entry_type` |
| Stored procedures | `sp_create_{table}.sql`, `sp_populate_{table}.sql` | |
| Dev-only procs | `sp_dev_{thing}.sql` — never deploy | |

The double-underscore linking table convention is deliberate: tab-completion is
unambiguous and the relationship is immediately readable (`fi__do` = figure ↔
domain, no deciphering required).

Shorthand used throughout: `sp_` = stored procedure, `fk_` = foreign key,
`pk_` = primary key, `moe` = margin of error.

### Every table creation is a function

Every table is created inside a `CREATE OR REPLACE FUNCTION` that:
- Accepts `debug boolean DEFAULT false`
- `DROP TABLE IF EXISTS` before `CREATE TABLE`
- Ends with a `SELECT reltuples::bigint` row-count return
- Has `COMMENT ON TABLE` and `COMMENT ON COLUMN` for every column
- Uses fully schema-qualified names (`ingenium.table_name`) everywhere

### `populate_ingenium()` conventions

- Every `PERFORM` call is fully schema-qualified: `PERFORM ingenium.create_ag_age(debug)`
- The `search_path` is prepended at the top of the function (matches `tempus` pattern)
- **Phase 1: all CREATEs** — list tables, time scale, core content, bib/narrative, linking tables, deferred FK constraints
- **Phase 2: all POPULATEs** — time scale, core content, scores, linking tables
- **Phase 3: views** — `create_ingenium_views()` called last

### PostgreSQL 18.3 specifics

- `GENERATED ALWAYS AS IDENTITY` — never `CREATE SEQUENCE` + `DEFAULT nextval()`
- No `WITH (OIDS=FALSE)`
- `INTEGER` for years (negative = BC, e.g. `-800` = 800 BC)
- `NUMERIC(6,2)` for normalized scores (0.00 – 100.00)
- `NUMERIC(9,6)` for latitude/longitude
- Every start/end year column has a paired `_moe` (margin of error) column, `NOT NULL DEFAULT 0`
- `NULL::integer` explicit cast in VALUES clauses to avoid type-inference issues

### bib_bibliography and n_narrative — deferred FK pattern

These two tables reference every other major entity table.  To avoid creation-
order dependencies, their FK constraints are NOT in the `CREATE TABLE` statement.
Instead, they are added after all other tables exist via:

```sql
PERFORM ingenium.sp_add_bib_fk_constraints();
PERFORM ingenium.sp_add_narrative_fk_constraints();
```

This is called in `populate_ingenium()` between the CREATE and POPULATE phases.

---

## Schema: Table Inventory and Row Counts (initial population)

### Time Scale

| Prefix | Table | Rows | Description |
|---|---|---|---|
| `ag_` | `ag_age` | 4 | Ancient, Medieval, Early Modern, Modern |
| `ep_` | `ep_epoch` | 14 | Named epochs within each Age |
| `pe_` | `pe_period` | 20 | Named periods within each Epoch |

### Core Content

| Prefix | Table | Rows | Description |
|---|---|---|---|
| `tr_` | `tr_tradition` | 6 | Western, Science, Chinese, Japanese, Arabic, Indian |
| `do_` | `do_domain` | 17 | Murray's domains within each tradition |
| `fi_` | `fi_figure` | 87 | Significant figures from Murray's inventory |
| `sc_` | `sc_score` | 90 | Normalized inventory scores per figure per domain |
| `wo_` | `wo_work` | 0 | Specific works — not yet populated |
| `pl_` | `pl_place` | 44 | Key historical cities with lat/lon |
| `mi_` | `mi_meta_invention` | 12 | Murray's enabling meta-inventions |
| `st_` | `st_stream` | 0 | Streams of accomplishment — not yet populated |

### Supporting

| Prefix | Table | Rows | Description |
|---|---|---|---|
| `bib_` | `bib_bibliography` | 0 | Bibliography entries — not yet populated |
| `n_` | `n_narrative` | 0 | Narrative text — not yet populated |
| `list_` | `list_bibliography_entry_type` | 6 | HYPERLINK, ETYMOLOGY, SYNOPSIS, CITATION, NOTE, IMAGE |
| `list_` | `list_narrative_type` | 5 | BIOGRAPHY, CONTEXT, SIGNIFICANCE, METHODOLOGY, SYNOPSIS |

### Linking Tables

| Table | Rows | Relationship |
|---|---|---|
| `fi__do` | 90 | figure ↔ domain |
| `fi__ep` | 110 | figure ↔ epoch (figures span multiple epochs) |
| `fi__pl` | 51 | figure ↔ place |
| `wo__fi` | 0 | work ↔ figure — not yet populated |
| `mi__do` | 28 | meta-invention ↔ domain |
| `st__ep` | 0 | stream ↔ epoch — not yet populated |
| `st__do` | 0 | stream ↔ domain — not yet populated |
| `st__pl` | 0 | stream ↔ place — not yet populated |

---

## Key Design Decisions

### `sc_score` is separate from `fi__do`

`fi__do` records domain membership. `sc_score` records the quantitative score.
They are separate because membership and score are logically distinct.
`populate_fi__do()` is derived directly from `sc_score` (any scored figure
belongs to that domain).

### `populate_sc_score` — one INSERT per domain

The original single INSERT with a large UNION ALL caused type-inference issues
with `NULL` values in VALUES clauses.  The refactored version uses one INSERT
per domain with an explicit `NULL::integer` cast for `sc_index_count`.  This
also makes the function far easier to debug — if one domain fails, it's
immediately obvious which one.

### `pl_place` tracks historical and modern names separately

`pl_name` is the historical name. `pl_modern_name` is the modern equivalent.
Example: `Constantinople` → `Istanbul`.

### `fi_active_year` (floruit)

Many ancient figures have unknown birth/death years. `fi_active_year` captures
the *floruit* — the period of documented activity. Queries should fall back to
`COALESCE(fi_birth_year, fi_active_year)` when placing figures on the timeline.

### Year convention

All years are `INTEGER`. Negative = BC. `800 BC = -800`, `1950 AD = 1950`.
No year-zero enforcement — documented in comments only.

---

## Working Queries

### Confirmed working as of initial population

```sql
-- Top N figures in a domain
SELECT * FROM ingenium.sp_top_figures('Western Music', 5);
SELECT * FROM ingenium.sp_top_figures('Physics', 10);

-- All figures active in a given epoch
SELECT * FROM ingenium.sp_figures_by_epoch('Renaissance');
SELECT * FROM ingenium.sp_figures_by_epoch('Classical Antiquity');
SELECT * FROM ingenium.sp_figures_by_epoch('Viennese Classical');

-- Figures active in a year range
SELECT * FROM ingenium.sp_figures_by_year_range(1750, 1830);
SELECT * FROM ingenium.sp_figures_by_year_range(-400, -300);

-- Cross-domain figures (Aristotle, Newton, Galileo, Su Shi...)
SELECT * FROM ingenium.v_cross_domain_figures;

-- Domain summary with figure counts and score ranges
SELECT * FROM ingenium.sp_domain_summary();

-- Meta-invention impact across domains
SELECT * FROM ingenium.sp_meta_invention_impact();

-- Full time scale hierarchy
SELECT * FROM ingenium.v_time_scale;

-- Full ranked score view
SELECT * FROM ingenium.v_score_ranked WHERE domain = 'Western Philosophy';

-- Row counts (health check)
SELECT relname AS table_name, n_live_tup AS row_count
FROM pg_stat_user_tables
WHERE schemaname = 'ingenium'
ORDER BY relname;
```

### Notable results

The Renaissance query returns 19 figures across 7 domains — Shakespeare,
Michelangelo, and Kepler all at 100 in their respective domains, Galileo
correctly appearing in both Astronomy and Physics.  Each cross-cut of the
timeline is a study in itself.

Cross-domain figures confirmed: Aristotle (Philosophy + Biology, avg 91.00),
Newton (Physics + Mathematics, avg 86.00), Galileo (Astronomy + Physics,
avg 71.80), Su Shi (Chinese Literature + Chinese Art, avg 73.50).

---

## Statistics and Ranking

Murray's ranking method is entirely expressible in native PostgreSQL.

### Native tools used

| Need | PostgreSQL feature |
|---|---|
| Ranking within domain | `RANK()`, `PERCENT_RANK()` |
| Normalization | Window functions partitioned by domain |
| Descriptive stats | `STDDEV()`, `AVG()`, `MAX()` |
| Correlation | `CORR()`, `REGR_SLOPE()` (available for future use) |

### Future: calling out from PostgreSQL

When clustering or ML inference is needed:
- **`pg_net`** — async HTTP POST to an external Python/R service
- **`PL/Python`** — embed `numpy`/`scipy`/`pandas` directly

Murray's current techniques do not require either.

---

## File Layout

```
ingenium/
├── CLAUDE.md                                          ← this file
├── initialize_ingenium.sql                            ← drop/create schema, \ir all scripts
├── populate_ingenium.sql                              ← master populate function
│
├── sp_create_ag_age.sql
├── sp_create_ep_epoch.sql
├── sp_create_pe_period.sql
├── sp_create_tr_tradition.sql
├── sp_create_do_domain.sql
├── sp_create_fi_figure.sql
├── sp_create_sc_score.sql
├── sp_create_wo_work.sql
├── sp_create_pl_place.sql
├── sp_create_mi_meta_invention.sql
├── sp_create_st_stream.sql
├── sp_create_bib_bibliography.sql                    ← FKs deferred; see sp_add_bib_fk_constraints()
├── sp_create_n_narrative.sql                         ← FKs deferred; see sp_add_narrative_fk_constraints()
│
├── sp_create_fi__do.sql
├── sp_create_fi__ep.sql
├── sp_create_fi__pl.sql
├── sp_create_wo__fi.sql
├── sp_create_mi__do.sql
├── sp_create_st__ep.sql
├── sp_create_st__do.sql
├── sp_create_st__pl.sql
├── sp_create_linking_tables.sql                      ← consolidated backup; not used by initialize
│
├── sp_create_and_populate_list_bibliography_entry_type.sql
├── sp_create_and_populate_list_narrative_type.sql
├── sp_dev_truncate_tables.sql                        ← dev only, never deploy
│
├── sp_populate_ag_age.sql
├── sp_populate_ep_epoch.sql
├── sp_populate_pe_period.sql
├── sp_populate_tr_tradition_and_do_domain.sql
├── sp_populate_pl_place.sql
├── sp_populate_fi_figure.sql
├── sp_populate_mi_meta_invention.sql
├── sp_populate_sc_score.sql                          ← one INSERT per domain; explicit NULL::integer cast
├── sp_populate_linking_tables.sql
│
├── sp_create_views_ingenium.sql                      ← views wrapped in function; called last
└── sp_queries_ingenium.sql                           ← sp_top_figures, sp_figures_by_epoch, etc.
```

---

## Open Items

- [ ] Wire `debug := true` to `LIMIT 1` in all `sp_populate_` functions
- [ ] Populate `wo_work` and `wo__fi` (specific works and their creators)
- [ ] Populate `st_stream` and its linking tables (streams of accomplishment)
- [ ] Populate `bib_bibliography` (hyperlinks, etymologies, synopses per entity)
- [ ] Populate `n_narrative` (biographical and contextual text per entity)
- [ ] Add `pl_place` entry for Kolkata (Tagore's city — currently a placeholder)
- [ ] Consider `list_status` for deprecated or uncertain entries
- [ ] Trigger or CHECK on `bib_bibliography` and `n_narrative` to prevent
      all-NULL FK rows (orphan entries)
- [ ] Companion documentation suitable for handing to Charles Murray
- [ ] `sp_populate_st_stream.sql` — design and write streams data
- [ ] Expand `fi_figure` to full Murray inventory (~4,000 figures)
- [ ] Expand `sc_score` with raw `sc_index_count` values from Murray's appendices

---

## Working Style Notes

- The author works in **Emacs** with **GPTEL** and **PostgresMCP** (MCP Hub).
- Editor: Emacs Org Mode for design notes (`.org` files), SQL for everything else.
- Shorthand: `sp_` = stored procedure, `fk_` = foreign key, `pk_` = primary key,
  `moe` = margin of error.
- Prefer **self-documenting names** over brevity. Tab-completion removes all ambiguity.
- When suggesting schema changes, explain the reasoning — the author thinks
  carefully about design and appreciates the rationale, not just the answer.
- The companion database `tempus` (geologic time scale) lives in the same
  PostgreSQL instance and uses identical conventions.
- The standard debug loop is: `drop schema ingenium cascade;`
  then `\i /home/wm/usr/src/db/ingenium/initialize_ingenium.sql`
  then `select ingenium.populate_ingenium();`

# Load Bearing Bits

<!-- TODO(andrew) One or two lines on what this site is about. -->

A sister site to [Load Bearing Math](https://loadbearingmath.com), built from the same content
engine: Phoenix 1.8 and LiveView, deployed on Railway.

## What's on the site

| Page | What it is |
|---|---|
| `/` | Landing page: featured topic, recently posted, collections, Foundations and Steel Threads |
| `/topics` | Every public topic, grouped by collection, with a "Browse by subject" row |
| `/articles` | Every public multi-part topic |
| `/collections/:slug` | One collection's topics |
| `/tags/:slug` | Every topic tagged with a subject |
| Topic pages | One LiveView per page, e.g. `/example`, `/example-part-one` |
| `/about`, `/sources` | About, and the books and datasets cited |

## How content is organized

Everything about a topic lives in one registry, `lib/load_bearing_bits/topics.ex`:

- **Kind:** `:series` (shown as **Article**, possibly multi-part), `:foundation` (a single-page
  primer on the basics), or `:steel_thread` (a single-page quickie).
- **Collection:** one home per topic, from `collections.ex`. Foundations and Steel Threads are
  collections with their own strips on the landing page.
- **Tags:** any number of subjects, from `tags.ex`. Each tag gets its own page.
- **Prerequisites:** foundation ids to read first, shown as "Before you start" in the sidebar.
- **`published_on`:** the date it went public. It orders "Recently posted" and drives the "New"
  badge, but isn't displayed.

Topics are **gated**: only ids listed in `public_topics` (`config/config.exs`) appear on the live
site and in the sitemap. Dev (`dev_routes`) shows everything. The list starts empty.

The scaffold ships one **example topic** (`:example`, two pages under
`lib/load_bearing_bits_web/live/example/`) plus an example collection and tag. It shows the
shape of a series, including a KaTeX-ready page and a Plotly chart, and the test suite runs
against it (`config/test.exs` makes it public in tests only). Replace it with the first real
topic and repoint the tests.

### Adding a topic

1. Add an entry to `topics.ex` (kind, collection, tags, prerequisites, lessons).
2. Add a LiveView under `lib/load_bearing_bits_web/live/` and a route in `router.ex`, inside a
   `live_session` with the `TopicAuth` hook like the example.
3. When it's ready to share, add its id to `public_topics` and set `published_on`.
4. Cite any new books or datasets on the Sources page (`live/sources_live.ex`).

The topic backlog lives in [docs/topic-ideas/README.md](docs/topic-ideas/README.md).

### Site identity

Name, home title, default description and author live in `lib/load_bearing_bits_web/seo.ex`.
The production domain is the `PHX_HOST` default in `config/runtime.exs`. The share card and
favicons use the site palette but still carry Load Bearing Math's I-beam mark: restyle `assets/og/og-image.html` and
`assets/og/icon.html`, then regenerate them with `assets/og/build-icons.ps1`.

## Getting it running

You'll need Elixir 1.20 and Erlang/OTP 29 (the versions in the `Dockerfile`) and Postgres.

```bash
mix setup       # deps.get + db create/migrate + asset setup/build
mix phx.server  # or `iex -S mix phx.server` if you want a console
```

Then open [`localhost:4000`](http://localhost:4000).

Dev expects Postgres on `localhost` with user/pass `postgres`/`postgres` (see `config/dev.exs`).
The Load Bearing Math container works as is; otherwise:

```bash
docker run -d --name optimization-algorithms-pg -e POSTGRES_PASSWORD=postgres -p 5432:5432 postgres:17
```

On Windows: `.gitattributes` keeps files at LF line endings so `mix format` behaves the same as
in CI. `priv/` is copied into `_build` rather than symlinked, so a changed static file may need
a server restart, as does any change to `config/*.exs`.

## Handy commands

```bash
mix precommit        # compile w/ warnings-as-errors, drop unused deps, format, test
mix test             # also creates/migrates the test db for you
mix hex.audit        # check deps for security advisories (CI runs this too)
```

## How changes ship

`main` is protected: changes go in on a branch, through a pull request, and merge once CI is
green. The full workflow is in [AGENTS.md](AGENTS.md).

1. **CI** (`.github/workflows/ci.yml`) runs on every push, PR and weekly: unused-deps check,
   `mix hex.audit`, compile with warnings as errors, format check, tests against Postgres, and a
   production asset build.
2. **Railway** deploys `main` once CI passes ("Wait for CI"). `railway.json` builds the
   `Dockerfile`, runs `/app/bin/migrate` before each deploy, and only switches traffic once
   `GET /health` returns 200.
3. **Dependabot** opens weekly update PRs for Hex packages and GitHub Actions.

Production needs these Railway variables: `DATABASE_URL`, `SECRET_KEY_BASE`
(`mix phx.gen.secret` makes one) and `PHX_HOST`.

## Go-live checklist

- [ ] Create the GitHub repo, push, and protect `main` (required check: `Build and test`)
- [ ] Replace the example topic, collection and tag with real ones
- [ ] Fill in every `TODO(andrew)` placeholder (`grep -rn "TODO(andrew)" lib`)
- [ ] Confirm the domain in `config/runtime.exs` and set `PHX_HOST` on Railway
- [ ] Restyle and regenerate the share card and favicons
- [ ] Point an uptime checker at `/health`

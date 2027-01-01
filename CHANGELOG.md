# Changelog

Plugin releases use the `v0.x.0` tags. The marketing skills also carry their own version line at the
top of each `SKILL.md` and shared reference file.

## Plugin 0.2.3 (marketing skills 1.6) · 2027-01-01

- **Demographics:** SparkToro no longer reports marital status, children, homeownership or net worth.
  The shared data guide now tells skills not to present them as measured results, and `define-my-icp`
  uses age, gender, education and salary for consumer audiences.

## Plugin 0.2.2 · 2026-12-15

- `sparktoro-skills-all.zip` holds only the seven marketing skills. `audience-research` stays in the
  Claude Code plugin and keeps its own zip. No skill changes.

## Plugin 0.2.1 (marketing skills 1.5) · 2026-12-14

Easier-to-read deliverables, from tester feedback:

- **Dates** are written for the reader ("Dec 13, 2026", or "13 Dec 2026" in the UK), not `2026-12-13`.
- **Report IDs** no longer appear in titles, header lines or sheet notes. Reports are named by title
  and date. The ID is kept only in the last row of the audience digest, where another skill can use it
  to reuse the report.
- **Tables instead of text blocks.** The audience digest, ICP card and pitch slide blocks are now
  tables, and lists with repeated fields (phrases, messaging, rules, content ideas) are too.
- **Older reports are found and reused.** Skills page through every `list_reports` page before
  proposing a new report, instead of checking only the newest 50.

## Plugin 0.2.0 (marketing skills 1.4) · 2026-12-01

Adds seven marketing skills to the `sparktoro` plugin: `define-my-icp`, `analyze-my-competitors`,
`build-my-outreach-list`, `plan-my-reddit-strategy`, `find-my-direct-ad-buys`, `prep-my-client-pitch`
and `plan-my-marketing-budget`. Releases now also include `sparktoro-skills-all.zip`.

Skill changes in 1.4:

- **Podcasts are a slow first call.** `get_podcasts` can take up to 2 minutes on first fetch, so it
  starts early with the other slow sections. The host comes back in the `author` field.
- **Over-index lookups page until every shortlisted site is found.** Compare mode can put niche domains
  past the first 250 rows. Skills page with `offset`, and mark anything still missing as "over-index
  not found" instead of guessing.
- Formatting fixes in the report-status steps.

## Marketing skills 1.3 · 2026-11-23

Limits on report spending:

- `analyze-my-competitors` reuses an existing client report even if its prompt pattern differs, and
  flags the mismatch. A same-pattern rebuild (1 report) is offered as an option, not the default.
- `plan-my-marketing-budget` creates at most 2 new reports per run (1 on the Spark plan). Adjacent
  audiences beyond that are recommended as next steps.
- All skills: a report that is still processing has not failed. Skills keep the same `report_id` and
  never create a new report because one is slow. Only a `failed` status justifies a retry, with a yes.
- All skills: at most one replacement report per audience. If it still doesn't fit, the skill uses
  the better report, flags the issue, and continues.

## Marketing skills 1.2 · 2026-11-19

Fixes from the first test run:

- Address-like city rows are never copied; geography is reported as states and major metros only.
- Demographic artifacts (fields at 100%, or data that can't fit the audience) are not presented as
  facts. Reports built around minors are used for their source lists only.
- Compare mode (`compare_to_country`) is used only to read `change` for an existing shortlist, never
  to find candidates.
- Paging stops at the affinity "cliff" instead of a fixed cutoff.
- The insider check covers every audience; competitors and category peers are flagged.
- UK and Canada: podcasts and creators are checked for country, and budgets use GBP and CAD.
- Rate cards older than 24 months are marked "outdated: request current".
- Reddit rules are never taken from mirror sites; search-sourced rules are labeled "unverified".
- Financial and alcohol-adjacent guidance; retail media (Amazon Ads) for consumer products.

## Marketing skills 1.1 · 2026-11-19

- Critical rules inline in every skill; unattended-run rule; a cap on status checks.
- Quota preflight; Quick and Full modes; cost and time estimates.
- Audience checks after each build (fit, thin data, familiarity, industry insiders).
- Shared business-types reference; coverage rule for markets outside the US, Canada and UK.
- A self-check, a worked example and "not for" description lines in every skill; the audience digest
  handoff between skills.

## Marketing skills 1.0 · 2026-11-19

First release of the seven marketing skills, including Amanda's budget skill.

## Plugin 0.1.0 · 2026-11-12

First release: the `audience-research` skill, the `/sparktoro:audience` command and the SparkToro
connector.

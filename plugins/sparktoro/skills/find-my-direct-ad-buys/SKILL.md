---
name: find-my-direct-ad-buys
description: Find paid sponsorship and direct ad-buy opportunities that performance ad platforms cannot reach - niche newsletters, independent podcasts, YouTube creators, community sites, trade publications and events the target audience over-indexes on - then research media kits, rate cards, formats and contacts and lay them out in an easy-to-scan spreadsheet with a recommended starting set. Use when a marketer asks where to sponsor, which newsletters or podcasts to advertise on, for direct or custom ad buys, media kits or rate cards. Not for earned PR or guest pitching (use build-my-outreach-list). Requires the SparkToro connector.
---

# Find my direct ad buys

Google, Meta and programmatic exchanges reach the big, generic sites. The sources an audience loves most
are often small, independent and sold only directly: a niche newsletter, a podcast, a creator, a trade
publication, an event.

This skill:

1. Finds those sources in SparkToro.
2. Filters out anything the ad platforms already reach.
3. Researches published advertising options and prices.
4. Lays them out side by side with a recommended starting set.

*Version 1.5 · 2026-12-14*

## Critical rules (always apply)

1. **Confirm before creating reports.** Never call `create_report` without the user's yes in this
   conversation. State the cost first. Unattended runs (a scheduled task, a "don't ask me" instruction, or no way to get a reply this turn) use existing reports only.
   - **Slow is not failed.** A report still processing keeps its `report_id`; never create another
     because one is slow. Only a `failed` status justifies a retry, and that still needs a yes.
   - **Check older reports too.** If no report on the first `list_reports` page fits, page with `scroll`
     until one does or `scroll` is null. Only then propose a new one.
   - **One replacement per audience, at most.** If the replacement still doesn't fit, use the better
     report, flag the issue, and continue.
2. **Coverage is US, Canada and UK only.** For other markets, say so at the start, and offer clearly
   labeled proxy data or web research only.
3. **Never invent** a price, audience size, contact or source. Write "no published rate: get a quote"
   or "not found".
4. **Contacts:** record only advertising contacts published by the seller. Never guess email
   addresses.
5. **Show the evidence.** Every row cites its SparkToro affinity or rank. Prices cite the page they
   came from, with its date. Include the audience digest in the summary document.
6. **Pull without stopping to ask.** Running this skill counts as the user naming the SparkToro
   sections below.
7. **No audiences of minors.** Build the audience around adult buyers if the product is used by
   under-18s.
8. **Privacy and currency.**
   - Never copy street addresses, PO boxes or other personal details found in SparkToro data. Report
     geography as states and major metros.
   - An existing report built around minors is used for its source lists only, never its
     demographics.
   - Use the market's currency: USD for `us`, GBP for `uk`, CAD for `ca`.
9. **Readable output.**
   - **Dates:** "Dec 13, 2026" for `us` and `ca`, "13 Dec 2026" for `uk`. Never `2026-12-13`.
   - **Reports:** refer to a SparkToro report by its name and the date it was created. Its ID appears
     in one place only, the last row of the audience digest, so another skill can reuse the report.
   - **Tables:** when items share the same fields, use a table. Never put content in a code block,
     except CSV data.

## Before you start

- **Requires the SparkToro connector (MCP) and web search.** Without web search, the result is a ranked
  shortlist marked "verify".
- **Read `references/sparktoro-data-guide.md` and `references/business-types.md`** once per session if
  you can.
- **Reports:** 0–1.
- **Modes:**
  - **Quick:** research the top 15 candidates. About 10–15 minutes.
  - **Full:** research up to 40. About 25–40 minutes.

  Both times are rough.
- If a newsletter-subscriber-estimate skill is available, use it to check newsletter reach claims.

## 1. Intake

Ask in one round:

1. **The audience:** an existing report or digest, or who to reach. Include the market, plus the main
   competitors so their properties can be excluded.
2. **Budget and window,** for example $10K over a quarter.
3. **The goal:** awareness, signups or leads, or sales.
4. **Formats:**
   - newsletter placements
   - podcast host-reads
   - YouTube integrations
   - sponsored posts
   - site takeovers
   - community or event sponsorships

   All formats are the default.

## 2. Preflight: fit, quota, budget and mode

1. **Fit.** Apply the business profile from `business-types.md`.
   - **Local:** local newsletters, local media, community and event sponsorships.
   - **Small B2B buyer group:** trade publications, association newsletters, conferences.
   - **Regulated:** check each seller's ad policy for the category. Many newsletters and podcasts
     exclude alcohol, gambling, cannabis, crypto or health claims.
   - **Nonprofit:** ask about nonprofit rates.
2. **Budget size:**
   - **Under about $2K:** recommend one or two small tests, or classifieds.
   - **Over about $250K:** say that programmatic and managed buys belong in the plan too, and that this
     list covers only the direct-buy slice.
3. **Quota and reuse.** Call `list_reports` and `get_quota`.
4. **Mode.** Default to Quick. State the plan.

## 3. Audience and check

Reuse or create a report (after a yes), and check status about every 10 s, up to 6 times. Still processing
means slow, not failed: keep the same `report_id` and check again later. Never create another report
because one is slow. Then check
the audience with `get_websites` (25) and `get_social` (25).

## 4. Pull the candidates

Page in 50s to the data guide's cutoffs.

| Call | Max (Quick / Full) | Candidates |
| --- | --- | --- |
| `get_websites` (default mode) | 50 / 150, to the cliff | Niche sites, newsletters, communities |
| `get_press` | 50 / 100 | Trade and niche publications |
| `get_podcasts` | 25 / 75 | Shows |
| `get_youtube` | 25 / 75 | Creator channels |
| `get_social` | 75 / 150 | Newsletter writers and creators who sell sponsorships |
| `get_website_categories` | top level | The content categories to search within |

**Then look up over-index for the shortlist.** Call `get_websites` with `compare_to_country: true` and
`limit: 250`, and read `change` for the domains you've already shortlisted. Rank by `change`, then
affinity: a high `change` means the audience is unusually concentrated there. If a shortlisted domain
isn't in those 250 rows, page with `offset` until all are found or `has_more` is false. Mark any still
missing as "over-index not found".

Never find candidates in compare mode. Its top rows are giant general sites (google.com, youtube.com,
amazon.com).

## 5. Keep only sources that need a direct buy

1. **Merge duplicates** across sections.
2. **Drop these:**
   - **Ad platforms:** social networks, search engines, YouTube.com as a platform, Reddit. Point to
     plan-my-reddit-strategy or plan-my-marketing-budget for those.
   - **Very large sites** (roughly 20M+ monthly visits). They're usually bought programmatically.
   - **Inactive sources:**
     - YouTube channels with no upload in about 12 months
     - podcasts with no episode in about 3 months (check by web search)
     - newsletters with no issue in about 3 months
   - **Official brand and studio channels,** competitors, and the user's own properties.
3. **Check for programmatic inventory.** Fetch `https://DOMAIN/ads.txt` for each remaining site.
   - **Many ad-exchange lines** (Google, Magnite, PubMatic, Index Exchange and so on): the site sells
     programmatically. Move it to a "reachable programmatically" list unless it also sells
     sponsorships or newsletter slots.
   - **No ads.txt, or only a few direct lines:** a likely direct buy.
   - **The fetch is blocked:** mark it "ads.txt unknown" and keep the source.
4. **Keep these:**
   - newsletters
   - independent and network-sold podcasts (note the network)
   - YouTube creators
   - communities and forums
   - trade publications
   - events the audience attends

## 6. Research advertising options

Go in order of rank and stop at the mode's depth. Open each page you use.

1. **Find the advertising page.** Search for "[name] advertise", "sponsor", "media kit" and "rate card",
   and check footer links. For podcasts, check the show notes, and Libsyn Ads, Acast or the host
   network.
2. **Record:**
   - formats
   - price per format and the pricing model (flat, CPM or per-episode)
   - claimed audience size, open rate or average views
   - minimums, packages, lead time and booking window
   - the contact or booking link
   - category restrictions
   - **the date of the media kit or rate card.** Over 24 months old means "outdated: request current".
3. **Derive CPM** = price ÷ (audience ÷ 1,000). Label audience figures as self-reported unless a third
   party verified them.
4. **No published rate:** write "get a quote", plus a cited benchmark for the category so the user knows
   the range.

## 7. Rank and recommend

Score each source on `change` and affinity, fit with the goal and formats, whether pricing is known, and
cost against the budget. Build a **starting set** of 3–6 sources that fits the budget:

- Mix formats.
- Keep about 20% of the budget unallocated, to rebook the best performer.
- Prefer several small tests to one big buy.
- Flag any placement that would use more than 50% of the budget.

## 8. Output

### 8a. A spreadsheet

Columns, in order:

1. Rank
2. Source
3. Type
4. URL
5. Over-index (`change`) or affinity
6. Reach (number, unit, self-reported or verified)
7. Formats
8. Listed price per format
9. Pricing model
10. Derived CPM
11. Minimum or lead time
12. Category restrictions
13. Media kit link
14. Contact
15. Notes

In a notes area, add the report's name and date, the business profile, and the "reachable
programmatically" list for the paid-media team.

### 8b. A one-page summary document

- the starting set, with its budget split and what each buys
- what was excluded and why
- tracking: a unique UTM link or code per placement, and the result to judge on
- a compliance note for regulated categories
- sources for every price and benchmark
- the audience digest

## 9. Self-check before delivering

- [ ] No addresses or personal details copied; the currency matches the market.
- [ ] Dates are written for the reader ("Dec 13, 2026"). Report IDs appear only in the audience digest.
- [ ] Repeated fields are in tables, the digest is a table, and only CSV data is in a code block.
- [ ] Wrong-side-of-market results, category peers and competitors are flagged and kept out of
      recommendations.
- [ ] Every price shows its date. Anything over 24 months old is marked outdated.
- [ ] Websites were paged to the cliff, not a fixed cutoff. Generic tools and platforms are dropped.
- [ ] Every price links to the page it came from, with a date. "Get a quote" appears wherever no rate
      was published.
- [ ] CPM math is correct, and audience figures are labeled self-reported or verified.
- [ ] The starting set fits the budget, with about 20% left unallocated. The arithmetic checks out.
- [ ] Ad platforms, giant sites, inactive and official sources are excluded; the ads.txt results are
      noted.
- [ ] Category restrictions are checked for regulated profiles.
- [ ] The audience digest is included.

## Example (abridged row)

| Rank | Source | Type | Over-index | Reach | Format | Price | Model | CPM | Media kit |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Example Weekly | Newsletter | +420% | 38K subs (self-reported) | Primary slot | $1,200 | Flat | $31.58 | example.com/sponsor (Nov 2026) |

(The values are illustrative of the format.)

## 10. Reply

Give the starting set and its split, how many sources have published rates and how many need quotes,
and the best-value placement found.

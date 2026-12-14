---
name: prep-my-client-pitch
description: Prepare audience-research insights that help an agency or consultancy win a new client pitch - research the prospect's audience and a competitor in SparkToro, compare against what the prospect does today, find surprising and actionable findings tied to the agency's services, and package them as slide-ready blocks (headline, data points, so-what, chart data, speaker notes) that paste into a pitch deck. Use when an agency or consultant asks to prep, research or build insights for a pitch, RFP, prospect meeting or new-business proposal. Not for ongoing client competitive work (use analyze-my-competitors). Requires the SparkToro connector.
---

# Prep my client pitch

Agencies win pitches by showing the prospect something true about their own customers that they didn't
know, and by tying it to what the agency would do about it.

This skill researches the prospect's audience, finds the 3–5 findings most likely to land, and formats
them so they paste straight into a deck.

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
   labeled proxy data or web research only. A pitch must never present proxy data as the prospect's
   market.
3. **Never invent** a number, date or source. Every slide number traces to a SparkToro section or an
   opened page.
4. **Research the company and its market, not individuals.** Don't profile named people at the
   prospect.
5. **Show the evidence.** Every slide carries a source line. The appendix includes the
   audience digest.
6. **Pull without stopping to ask.** Running this skill counts as the user naming the SparkToro
   sections below.
7. **No audiences of minors.** If the prospect sells to under-18s, build the audience around parents or
   educators.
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

- **Requires the SparkToro connector (MCP). Web search is strongly recommended,** for the "where they
  are vs. where you are" comparison.
- **Read `references/sparktoro-data-guide.md` and `references/business-types.md`** once per session if
  you can.
- **Reports:**
  - **Quick mode:** 1 report (the prospect). About 10 minutes.
  - **Full mode:** 2 reports (the prospect plus a competitor). About 20 minutes.

  Both times are rough.

## 1. Intake

Ask in one round:

1. **The prospect:** name, domain, what they sell and to whom. Include the market (critical rule 2).
2. **The agency's services in this pitch.** Pick all that apply:
   - SEO and content
   - PR
   - social and creators
   - paid media
   - brand and positioning
   - community
   - full-service
3. **The pitch:** the date, the format (deck, workshop or RFP), and any brief or RFP text. Paste it if
   possible.
4. **A competitor** the prospect worries about (Full mode).

## 2. Preflight: fit, quota and mode

1. **Fit.** Apply the business profile from `business-types.md`, and note what it changes for the
   pitch.
   - **Local prospect:** local channels and local search insights.
   - **Small B2B buyer group:** trade media and events.
   - **Regulated:** the compliance angle can be a selling point.
   - **Two-sided:** pick the side the brief cares about.
2. **Quota and reuse.** Call `list_reports` and `get_quota`. A digest from an earlier skill run can
   replace the prospect pull.
3. **Mode.** Default to Quick on the Spark plan, or when no competitor is named. State the plan.

## 3. Build and check the audience

1. **The prospect's audience:**
   - "customers and likely buyers of [domain]'s [product or service]".
   - If the brief targets a new customer type, build that audience instead and say why.
2. **The competitor (Full mode):** the same pattern and country.
3. **Create and wait.** Create after the user says yes, and check status about every 10 s, up to 6 times. Still processing
   means slow, not failed: keep the same `report_id` and check again later. Never create another report
   because one is slow.
4. **Check each audience.** Pull `get_websites` (25) and `get_social` (25) and confirm the top results
   fit. A misfit audience will embarrass the agency in the room, so fix the prompt first. Create at most
   one replacement. If it still doesn't fit, use the better of the two, flag it, and continue.

## 4. Pull the data, steered by the services

Start the slow sections first. Page to the data guide's cutoffs.

**Always, for the prospect:**

- `get_demographics` (apply the cleaning rules)
- `get_websites` (50)
- `get_networks` (15)
- `get_social` (50)
- `get_podcasts` (25)
- `get_youtube` (25)
- `get_search_keywords` (50)
- `get_prompts` (all, about 20)
- `get_bio_keywords` (40), with the résumé-noise check

**Add by service:**

| Service | Extra calls |
| --- | --- |
| SEO and content | `get_website_categories`; `get_search_keywords` up to 100 (use `volume_change_yoy_pct` for rising terms) |
| PR | `get_press` (75) |
| Social and creators | `get_social` up to 100; `get_youtube` up to 50 |
| Paid media | `get_websites` with `compare_to_country: true`; `get_apps` (the relevant `app_type`); `get_tam` |
| Brand and positioning | `get_brands` (40, after websites, search keywords and demographics); `get_tam` |
| Community | `get_reddit` (to affinity 30) |

**For the competitor (Full mode):** websites, networks, social, podcasts and search keywords only.

## 5. Learn what the prospect does today (web)

Open the following, and note what you find:

- **The homepage:** headline, who it says it's for, and the words it uses most.
- **Social profiles linked from the site:** which networks, and roughly how often they post.
- **The blog or content hub:** topics and recency.
- **Press and podcast appearances** from the past 12 months.
- **Ad libraries** (Meta Ad Library, Google Ads Transparency Center), if it's quick to check.

If no web tool is available, ask the user what the prospect does today, or skip the comparison slide.

## 6. Find the insights

Draft 8–10 candidates, each with a specific SparkToro number. Look for these types:

1. **A surprising attention source** the prospect isn't present on.
2. **A channel mismatch:** active on a network that under-indexes, or absent from one that
   over-indexes.
3. **A language gap:** the audience's words vs. the homepage's words. Use search keywords and AI
   prompts if the bio keywords fail the noise check.
4. **An unmet intent:** a cluster of AI prompts or searches the prospect's content doesn't answer.
5. **A rising trend:** sources or search terms that are rising (`trend_6mo`, `volume_change_yoy_pct`).
6. **Competitor contrast** (Full mode): attention overlap and competitor-only sources.
7. **Market size:** the TAM with its rationale.
8. **Who they really are:** cleaned demographics that differ from what the marketing implies.

Keep the best 3–5 that pass all four tests:

- **New:** would the prospect plausibly not know it already?
- **Specific:** does it have a number and a name?
- **Actionable by this agency:** does it lead to one of the pitched services?
- **Defensible:** is the evidence clear if someone pushes back?

## 7. Output: slide-ready blocks

Write a document titled "[Prospect]: Audience Insights for [Agency] Pitch".

**Part A: deck blocks,** in this order:

1. Your audience at a glance
2. 3–5 things you may not know (one block each)
3. Where they are vs. where you are
4. How you compare with [competitor] (Full mode)
5. What we'd do first: 3 quick wins, each tied to a service and an insight

Each block is a heading (the slide title: max 10 words, states the finding) followed by a two-column table,
so it pastes cleanly:

| Part | What goes in it |
| --- | --- |
| **Key numbers** | 2–3 points, each with a number and its SparkToro section |
| **So what** | One sentence tied to the agency's service |
| **Chart** | The chart type. Put its data in a small table (label, value) under the block |
| **Speaker note** | 2–3 sentences, including how to handle pushback |
| **Source line** | "Source: SparkToro audience research, [month year]" |

**Part B: chart data.** Each chart's data as a CSV block.

**Part C: appendix.**

- the method: prompt(s), report names and dates, business profile
- the full channel and source tables
- the insights that didn't make the cut, as backup slides
- the audience digest, plus one row for a competitor's report: company, prompt, the date it was created
  and its report ID

If your assistant can make slides, offer to build the deck from Part A after the user reviews it.

## 8. Self-check before delivering

- [ ] No addresses or personal details copied; the currency matches the market.
- [ ] Dates are written for the reader ("Dec 13, 2026"). Report IDs appear only in the audience digest.
- [ ] Repeated fields are in tables, the digest is a table, and only CSV data is in a code block.
- [ ] Wrong-side-of-market results, category peers and competitors are flagged and kept out of
      recommendations.
- [ ] Every price shows its date. Anything over 24 months old is marked outdated.
- [ ] Websites were paged to the cliff, not a fixed cutoff. Generic tools and platforms are dropped.
- [ ] Every number on a slide traces to a SparkToro section or an opened page.
- [ ] Slide titles state findings and are 10 words or fewer.
- [ ] Every insight passes all four tests and maps to a pitched service.
- [ ] Demographics are cleaned. Any proxy-country data is labeled on the slide itself.
- [ ] Chart CSVs match the numbers on the slides.
- [ ] The audience digest is in the appendix. No named individuals at the prospect are
      profiled.

## Example (abridged block)

**Your buyers listen to 3 podcasts you've never been on**

| Part | |
| --- | --- |
| **Key numbers** | 3 of their top 10 podcasts are hosted by practitioners (podcasts, ranks 1, 3 and 6). LinkedIn under-indexes 31% vs. the US average (networks). |
| **So what** | A founder guest tour reaches them where competitors aren't, which is our PR offer. |
| **Chart** | Bar chart of podcast rank |
| **Speaker note** | Expect "we tried podcasts". The difference is these 3, chosen by audience data. |
| **Source line** | Source: SparkToro audience research, Nov 2026 |

| Podcast | Rank |
| --- | --- |
| Show A | 1 |
| Show B | 3 |
| Show C | 6 |

(The values are illustrative of the format.)

## 9. Reply

Give the 3 strongest insights, one line each, with the service each one sells. Then ask whether to turn
the blocks into slides.

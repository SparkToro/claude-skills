---
name: define-my-icp
description: Define an ideal customer profile (ICP) or persona from real SparkToro audience data - who the buyers are, the words they use, what they search and ask AI about, where their attention goes, which brands they trust and how big the market is - plus a pasteable ICP card and audience digest for other skills. Use when a marketer asks to define, build, refresh or validate an ICP, persona, buyer profile or target audience. Not for competitor comparisons (use analyze-my-competitors) or channel budgets (use plan-my-marketing-budget). Requires the SparkToro connector.
---

# Define my ICP

Turn a description of a business into an ideal customer profile backed by SparkToro data. It covers who
the customers are, how they describe themselves, what they search for and ask AI about, where they pay
attention, which brands they trust, and how big the market is.

The output includes an **audience digest**. The other SparkToro skills can reuse it without pulling the
same data again, so this is the best first run for any new client.

*Version 1.6 · 2027-01-01*

## Critical rules (always apply)

1. **Confirm before creating reports.** Never call `create_report` without the user's yes in this
   conversation. Say the cost first, for example: "This uses 1 of your 8 remaining reports."
   Unattended runs (a scheduled task, a "don't ask me" instruction, or no way to get a reply this turn) use existing reports only, unless the user approved new ones in advance.
   - **Slow is not failed.** A report still processing keeps its `report_id`; never create another
     because one is slow. Only a `failed` status justifies a retry, and that still needs a yes.
   - **Check older reports too.** If no report on the first `list_reports` page fits, page with `scroll`
     until one does or `scroll` is null. Only then propose a new one.
   - **One replacement per audience, at most.** If the replacement still doesn't fit, use the better
     report, flag the issue, and continue.
2. **Coverage is US, Canada and UK only.** For any other market, say so at the start. Offer clearly
   labeled proxy data, or web research only. Never present another country's data as the user's
   market.
3. **Never invent** a number, rate, date, contact or source. Write "not found" or "verify" instead.
4. **Contacts:** record only details published for business use. Never guess or construct email
   addresses, and never profile private individuals.
5. **Show the evidence.** Cite the SparkToro section and value behind every claim, and
   include the audience digest.
6. **Pull without stopping to ask.** Running this skill counts as the user naming the SparkToro
   sections below, so pull those (and no others) without waiting for direction.
7. **No audiences of minors.** For products used by under-18s, build the audience around the adult
   buyers, such as parents or educators.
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

- **Requires the SparkToro connector (MCP).** If no SparkToro tools are available, stop and ask the user
  to connect it.
- **Read two references once per session if you can:**
  - `references/sparktoro-data-guide.md`: paging, cleaning rules, tool details, platform adaptations.
  - `references/business-types.md`: how to adapt to the business.

  If you can't open them, the rules above and the steps below are enough to run.
- **Reports:** 0–1 in either mode.
- **Time:** Quick takes about 5 minutes, Full about 10–15. These are rough estimates; first-time pulls
  of slow sections add time.

## 1. Intake

Ask only what the request didn't answer, in one round:

1. **What is sold, and to whom?** The product or service, its website and its price range.
2. **Who buys today?** 2–3 example customers, job titles, or a short description. Existing persona docs
   are welcome.
3. **The market:** country (US, Canada or UK), plus any region or city. If it's another country, apply
   critical rule 2.
4. **Main competitors (optional),** so their sites can be flagged in the results.
5. **Anything unusual about the business.** Examples:
   - a marketplace with two sides
   - a nonprofit with donors and volunteers
   - a regulated category
   - a product used by under-18s

If the user gives only a website, use it. Unattended: assume, and list the assumptions at the top.

## 2. Preflight: fit, quota and mode

1. **Fit.** Match the business to one or more profiles in `business-types.md`, and say which in one
   line. Two-sided businesses get one ICP per side; ask which first. Nonprofits separate donors,
   volunteers and the people served.
2. **Quota.** Call `list_reports` (limit 50) and `get_quota`. Reuse a report or audience digest that
   already fits.
3. **Mode:**
   - **Quick:** one report; skip `get_brands`, `get_apps` and `get_website_categories`; top 10 per
     source list.
   - **Full:** everything in step 4.

   Default to Quick on the Spark plan, or when quota is low. State the plan in one line.

## 3. Find, build and check the audience

1. **Reuse** a report if one fits. Otherwise, draft a people prompt, show it, get a yes, create it, and
   check status about every 10 s, up to 6 times. Still processing
   means slow, not failed: keep the same `report_id` and check again later. Never create another report
   because one is slow.
2. **Prompt patterns:**
   - **B2B:** job titles, seniority, company type and size, and what they're responsible for or buy.
   - **B2C:** life stage, interests, comparable products or brands, and willingness to pay.
   - **Website-led:** "customers and likely buyers of example.com".
   - **New category:** the problem they have and their current workaround.

   Put sub-country geography in the prompt.
3. **Check the audience.** Pull `get_websites` (25) and `get_social` (25):
   - Do the top 10 fit? Watch for brand names that are common words pulling in the wrong meaning.
   - Is the data thin (under about 50 websites in `pagination.total`)?
   - Is the client's own brand at the top?

   If the audience is wrong, show why and propose a new prompt before going further. Create at most
   one replacement. If it still doesn't fit, use the better of the two, flag it, and continue.

## 4. Pull the data

Start the slow sections first (bio keywords, search keywords, AI prompts). Page in 50s to the cutoffs in
the data guide. "Max" is the most rows to keep.

| Call | Mode | Max | Used for |
| --- | --- | --- | --- |
| `get_bio_keywords` | both | 50 | Self-description (run the résumé-noise check) |
| `get_search_keywords` | both | 50 | Search intent and pain points |
| `get_prompts` | both | all (~20, unranked) | What they ask AI about: jobs to be done |
| `get_demographics` | both, once | n/a | Who they are (apply the cleaning rules) |
| `get_websites` | both | 50 | Where they read |
| `get_networks` | both | 15 | Platforms they over- or under-use |
| `get_social` | both | 50 | Who they follow |
| `get_podcasts` | both | 25 | What they listen to |
| `get_youtube` | both | 25 | What they watch (active channels only) |
| `get_reddit` | both | 1 page | Where they discuss |
| `get_tam` | both | n/a | Market size and its rationale |
| `get_website_categories` | Full | top level | Content categories |
| `get_apps` | Full | 30, one `app_type` | Tools they use (`productivity` for B2B) |
| `get_brands` | Full, last | 30 | Trusted brands |

## 5. Build the ICP

Keep the evidence for every claim.

1. **Clean the data.**
   - Drop demographic fields that are more than 50% unknown.
   - Use degree type, not highest degree.
   - For B2C, skip job and company fields.
   - Run the résumé-noise check on bio keywords; if they fail, take language from search keywords,
     AI prompts and subreddits instead, and say so.
   - Merge duplicate sources that appear in several sections.
2. **Who they are.**
   - B2B: the top 3 roles, the seniority mix, the top industries, the company-size mix.
   - B2C: age and gender mix, education, salary band.
   - Both: the top regions if the market is regional.
3. **Their words.** 10–15 phrases, each tagged with its source (bio, search or AI prompt).
4. **Jobs to be done and pain points.** 3–5 clusters from search and AI prompts, each in the audience's
   own words.
5. **Where their attention goes.**
   - The top 5 per source type, by affinity or rank. Mark rising sources with `trend_6mo`.
   - Networks that over- and under-index (`change`).
   - Platforms that matter but where SparkToro has no creator list.
6. **Brands and tools they trust** (Full mode). Flag competitors and possible partners.
7. **Market size.** The TAM, its growth and its rationale.
8. **Sub-segments.** 2–3, but only if the data shows them; for example, hobby subreddits vs. trade
   subreddits, or two distinct role groups.
9. **Who it's not.** Signals that someone is outside the ICP. Include industry insiders when they show
   up in a consumer audience.
10. **The ICP statement.** One paragraph: who they are, what they want, what they believe, where to
    reach them.

## 6. Output: an ICP document

Title it "[Client or product]: Ideal Customer Profile". Under the title, put one short line: the date,
the market and the business profile.
Then these sections:

1. **ICP in one paragraph.**
2. **ICP card:** a two-column table of 8–10 short rows covering who, roles (B2B) or age and
   gender mix (B2C), pains, their words, top 3 channels, top 3 sources, trusted brands and market size.
3. **Who they are:** a table of cleaned fields only.
4. **Their words:** a table of phrase, source and affinity.
5. **Jobs to be done and pain points:** a table of job, pain, and evidence in their words.
6. **Where to reach them:** a networks table with the index for each, then a table of the top sources
   by type.
7. **Brands and tools they trust** (Full mode).
8. **Market size,** with its rationale.
9. **Sub-segments and who it's not.**
10. **Open questions:** what to confirm with real customers.
11. **Audience digest:** the table from the data guide, section 8.

## 7. Self-check before delivering

- [ ] No addresses or personal details copied; the currency matches the market.
- [ ] Dates are written for the reader ("Dec 13, 2026"). Report IDs appear only in the audience digest.
- [ ] Repeated fields are in tables, the digest is a table, and only CSV data is in a code block.
- [ ] Wrong-side-of-market results, category peers and competitors are flagged and kept out of
      recommendations.
- [ ] Every price shows its date. Anything over 24 months old is marked outdated.
- [ ] Websites were paged to the cliff, not a fixed cutoff. Generic tools and platforms are dropped.
- [ ] Every claim names its SparkToro evidence; there are no invented numbers.
- [ ] Demographic fields more than 50% unknown are left out; degree type is used; B2C job fields are
      skipped.
- [ ] The résumé-noise check was applied to bio keywords, and the result is stated.
- [ ] Inactive and official YouTube channels are removed or tagged; duplicates are merged.
- [ ] The business profile is applied. A market outside the US, Canada and UK is flagged. There's one
      ICP per side for a two-sided business.
- [ ] The audience digest is included, with the prompt, the report date and the report ID.

## Example (abridged ICP card)

| ICP card | |
| --- | --- |
| **Who** | Marketing directors and agency owners at 50–500 person B2B firms who commission audience research |
| **Roles** | Marketing Director 18%, Agency Owner/Founder 14%, Head of Content 9% (demographics) |
| **Pains** | Proving channel ROI; finding where buyers actually are (AI prompts, search keywords) |
| **Their words** | "audience research", "zero-click", "dark social", "brand visibility" (search, bios) |
| **Channels** | LinkedIn +41%, X +22%, YouTube +6% vs. US average (networks) |
| **Top sources** | Marketing Brew (affinity 81), Everyone Hates Marketers (podcast, rank 2), r/marketing (affinity 88) |
| **Trusted brands** | HubSpot, Semrush, Canva (brands) |
| **Market** | ~410K people, +6% year over year (TAM; rationale: BLS marketing manager counts × B2B share) |

(The values are illustrative of the format, not real data.)

## 8. Reply

Give the ICP statement in 1–2 sentences, the most surprising finding, and an offer to run a next skill on
this audience (outreach list, competitors, Reddit or budget).

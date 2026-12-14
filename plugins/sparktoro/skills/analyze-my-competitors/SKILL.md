---
name: analyze-my-competitors
description: Run a competitive analysis combining SparkToro audience data with web research - attention overlap between each company's audience, sources only competitors reach, the client's moat, channel mix, positioning and messaging, press and podcast footprint, search and AI-prompt gaps, and a list of open opportunities. Use when a marketer asks to analyze, compare, benchmark or map competitors. Not for defining a single ICP (use define-my-icp) or pitch prep for a prospect (use prep-my-client-pitch). Requires the SparkToro connector.
---

# Analyze my competitors

Compare a client with 1–5 competitors on two levels:

- **Audience and attention,** from SparkToro: where each company's audience pays attention, what's
  shared, what's unique.
- **Market-facing moves,** from the web: positioning, pricing, press, podcasts and launches.

The output is a side-by-side matrix and a short list of opportunities the client's rivals are missing.

*Version 1.5 · 2026-12-14*

## Critical rules (always apply)

1. **Confirm before creating reports.** Never call `create_report` without the user's yes in this
   conversation. State the cost first, for example: "This needs 4 new reports and you have 7 left."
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
4. **Contacts:** record only details published for business use. Never guess email addresses, and
   never profile private individuals.
5. **Show the evidence.** Cite the SparkToro section and value behind every finding, and
   include the audience digest.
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

- **Requires the SparkToro connector (MCP) and web search.** Without web search, the positioning and
  footprint sections are marked "verify".
- **Read `references/sparktoro-data-guide.md` and `references/business-types.md`** once per session if
  you can.
- **Reports:** one per company, minus any that already exist.
  - **Quick mode:** the client plus the 2 closest competitors.
  - **Full mode:** the client plus up to 5 competitors.
- **Time:** Quick takes about 10–15 minutes, Full 20–40. These are rough estimates.

## 1. Intake

Ask in one round:

1. **The client's domain,** and what it sells.
2. **Competitors:** 1–5 domains, or "suggest some".
3. **The market:** US, Canada or UK, plus any region (critical rule 2).
4. **Focus:**
   - positioning
   - channels and attention
   - search and AI visibility
   - the full picture (default)

## 2. Preflight: fit, quota and mode

1. **Fit.** Match the business profile in `business-types.md`.
   - **Local businesses:** use competitors in the same metro, and put the metro in every prompt.
   - **Two-sided businesses:** compare the same side across companies.
   - **Small B2B buyer groups:** expect thin data, and give web research more weight.
2. **Quota.** Call `list_reports` (limit 50) and `get_quota`. Count the reports to reuse and the new
   ones needed.
3. **Mode.** Offer Quick or Full with the report count and rough time for each. Default to Quick on the
   Spark plan, or when remaining reports are fewer than twice what Full needs.

## 3. Suggest competitors (only if asked)

From the client's report:

- `get_brands` (50, after websites, search keywords and demographics): brands in the client's category.
- `get_websites`: competitor domains in the top results.

Add web searches for "[category] alternatives" and "[client] vs". Propose 3–5 competitors with a
one-line reason each, and get a yes before building any reports.

## 4. Build, reuse and check the reports

- **One pattern for every company,** so the reports compare fairly: "customers and likely buyers of
  [domain]'s [product or service]" plus the same geography. Only the domain changes.
- **Reuse matches** from `list_reports`, even if their prompt pattern differs, as long as the country
  matches. Flag the mismatch in the output. Offer a rebuild on the same pattern (1 report) as an
  option, not the default.
- **Create and wait.** Create the missing reports after the user says yes, and check each one's status
  about every 10 s, up to 6 times. Still processing
  means slow, not failed: keep the same `report_id` and check again later. Never create another report
  because one is slow.
- **Check each audience.** Pull `get_websites` (25) and `get_social` (25), and confirm the top results
  fit the company.
  - Small or new competitors can produce thin or off-target audiences. Drop or flag them rather than
    compare on bad data.
  - Common-word brand names are the usual cause of an off-target audience.

## 5. Pull the data, one report at a time

Pull and summarize each report before moving on; keep about 20 lines of notes per company. Start the
slow sections first. Page in 50s to the data guide's cutoffs.

| Call | Max per report | Used for |
| --- | --- | --- |
| `get_search_keywords` | 50 | Search intent overlap |
| `get_prompts` | all (~20) | AI-prompt topics |
| `get_bio_keywords` | 30 (Full) | Self-description (run the résumé-noise check) |
| `get_websites` | 100 | Attention overlap, and the direct signal |
| `get_social` | 100 | Shared and unique accounts |
| `get_podcasts` | 50 | Shared and unique shows |
| `get_youtube` | 50 | Shared and unique channels (active ones only) |
| `get_press` | 50 | Outlets reaching each audience |
| `get_networks` | 15 | Platform mix (`change`) |

For the client only, add `get_demographics` and, if market size matters, `get_tam`. Pull competitor
demographics only if the user asks who differs.

## 6. Analysis

### 6a. Attention overlap

Never call it "audience overlap": SparkToro shows which sources an audience pays attention to, not
which individual people are in two reports.

1. **Merge duplicates** across websites, press and social within each report.
2. **Compare each pair** (client vs. each competitor) on their lists of websites, social accounts and
   podcasts:
   - shared count
   - shared count as a % of the client's list
   - a weighted score: the sum of the smaller of the two affinities for each shared source

   Use code if you can; otherwise count by hand and show the counts.
3. **Direct signal:** does a competitor's domain or account appear in the client's audience results, or
   the other way round? This is the strongest overlap evidence.
4. **Bucket the notable sources:**
   - **Shared:** high in both audiences.
   - **Competitor-only:** white space for the client.
   - **Client-only:** the client's moat.

   Use `trend_6mo` to flag rising sources in the competitor-only bucket.

### 6b. Channel mix

Put each network's `change` side by side, and flag gaps of 30 points or more.

### 6c. Language and intent

- Compare AI prompts and search keywords across companies. List terms and pains that are high for
  competitor audiences and missing for the client.
- Use bio keywords only if they pass the noise check.

### 6d. Positioning (web)

For each company, open the homepage, the pricing page, one product page, and the about or customers
page. Record:

- the headline promise (under 15 words, quoted)
- who it says it's for
- pricing model and entry price, or "not published"
- the top 3 differentiators
- proof: named customers, reviews
- the latest launch from the past 12 months, with its date

### 6e. Earned footprint (web)

Find press coverage and podcast appearances from the past 12 months. Then cross-check: are competitors
appearing on outlets and shows the client's audience over-indexes on?

## 7. Output: a competitive analysis document

Title it "[Client]: Competitive Analysis". Under the title, put one short line: the date,
the market and the business profile.
Then these sections:

1. **Summary:** 3 sentences covering the closest competitor by attention overlap, the biggest gap and
   the best opportunity.
2. **Competitor matrix.** One row per company. Columns:
   - headline
   - who it's for
   - entry price
   - differentiators
   - top 3 networks (with `change`)
   - top 3 unique sources
   - recent launch
3. **Attention overlap:** a pairwise table of shared count, %, weighted score and direct signal.
4. **Where competitors reach and the client doesn't:** source, type, affinity in each audience, which
   competitors, trend, and how to get there (pitch, sponsor, guest or advertise).
5. **The client's moat.**
6. **Channel mix:** a table of networks by company, with `change` in each cell.
7. **Language and intent gaps:** a table of term, who it's high for, and affinity.
8. **Earned footprint:** a table of company, outlet or show, date and link.
9. **Opportunities:** 5 numbered actions. Each cites its evidence and names the skill that can carry
   it out next.
10. **Audience digest for the client's report.** Add one row per competitor report: company, prompt, the
    date it was created and its report ID.
11. **Sources:** the pages opened, with dates.

## 8. Self-check before delivering

- [ ] No addresses or personal details copied; the currency matches the market.
- [ ] Dates are written for the reader ("Dec 13, 2026"). Report IDs appear only in the audience digest.
- [ ] Repeated fields are in tables, the digest is a table, and only CSV data is in a code block.
- [ ] Wrong-side-of-market results, category peers and competitors are flagged and kept out of
      recommendations.
- [ ] Every price shows its date. Anything over 24 months old is marked outdated.
- [ ] Websites were paged to the cliff, not a fixed cutoff. Generic tools and platforms are dropped.
- [ ] New reports used one prompt pattern and country. Any reused report with a different pattern is
      flagged as a mismatch, and a rebuild was offered, not done by default.
- [ ] Off-target or thin competitor audiences are dropped or flagged.
- [ ] The text says "attention overlap" and never "audience overlap"; the counts and math are
      correct.
- [ ] Duplicates are merged; inactive and official channels are handled.
- [ ] Every positioning fact comes from an opened page, with its date; prices are not guessed.
- [ ] Every finding names its SparkToro evidence; every report is in the digest.

## Example (abridged overlap row)

| Pair | Shared websites | % of client list | Weighted | Direct signal |
| --- | --- | --- | --- | --- |
| Client vs. Rival A | 31 of 100 | 31% | 1,420 | rivala.com is #7 in the client's audience (aff 74) |

(The values are illustrative of the format.)

## 9. Reply

Give the closest competitor, the biggest gap, the top opportunity, and the suggested next skill.

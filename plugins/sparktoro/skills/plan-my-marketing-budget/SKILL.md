---
name: plan-my-marketing-budget
description: Turn SparkToro audience research into a launch or campaign budget plan - where to spend a set budget over a set period, with named channels, creators and placements, cited cost benchmarks, what the money buys, messaging angles, a measurement plan with a decision point and a pre-spend checklist. Adapts to B2B, SaaS, consumer, DTC, apps, games, local and nonprofit. Use when a marketer asks where to spend a marketing budget, how to allocate launch spend, or for a media or channel plan. Not for a list of sponsorship rate cards alone (use find-my-direct-ad-buys). Requires the SparkToro connector.
---

# Plan my marketing budget

Answer "We're launching X. Here's our audience research. Where should we spend our $N?" with a plan
grounded in SparkToro data and real, cited costs.

*Version 1.5 · 2026-12-14. Originally designed by Amanda at SparkToro; revised after test runs on B2B
and games audiences.*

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
3. **Never invent** a cost, rate, date or source. Write "no published rate: get a quote". Label every
   figure a published market average, not a quote. Never forecast revenue or return on spend.
4. **Contacts:** only published business contacts. Never guess email addresses.
5. **Show the evidence.** Every channel cites its SparkToro evidence, and every cost cites its source
   page and date. Include the audience digest in the plan.
6. **Pull without stopping to ask.** Running this skill counts as the user naming the SparkToro
   sections below.
7. **No audiences of minors.** Build the audience around adult buyers if the product is used by
   under-18s, and never plan ads aimed at minors.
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

- **Requires the SparkToro connector (MCP) and web search.** Costs must be looked up, never remembered.
- **Read `references/sparktoro-data-guide.md` and `references/business-types.md`** once per session if
  you can.
- **Reports:** at most 2 new per run (1 on the Spark plan). Prefer existing ones.
- **Modes:**
  - **Quick:** one report, benchmarks for the top 3 channels, and named targets for the top 2. About
    10–15 minutes.
  - **Full:** everything below. About 25–40 minutes.

  Both times are rough.

## 1. Intake

Ask in one round. Ask only what the request didn't answer.

1. **What's launching:** the product or offer, its price, and its category:
   - B2B or SaaS
   - consumer or DTC
   - mobile app
   - game
   - local or service
   - nonprofit
   - other
2. **The market:** US, Canada or UK, plus any region (critical rule 2), and the main competitors.
3. **Budget and period.** Offer 3 sensible amounts plus "Other". The default period is 6 weeks.
4. **Main goal:**
   - sales or paid signups
   - free signups, a waitlist or wishlists
   - leads or demos
   - installs
   - donations
   - awareness
5. **Assets** (multi-select):
   - a founder or spokesperson willing to be the face
   - an email list
   - ad creative ready
   - a big social following
   - a PR or outreach team
6. **Timing:** launch date, or whether it has already launched. Ask about any fixed event to build
   toward, such as a trade show, a platform festival or a holiday.

If your assistant limits the number of questions, keep budget, goal, assets and timing, and assume the
rest. Unattended: assume, and put the assumptions at the top.

## 2. Preflight: fit, budget, quota and mode

1. **Fit.** Apply the business profile(s) from `business-types.md`, especially:
   - its channel adjustments and its primary metric
   - compliance flags for regulated categories
   - local, two-sided and nonprofit handling
2. **Budget size:**
   - **Under about $2K:** one paid test at most, or free channels only. Explain why.
   - **Over about $250K:** add programmatic, upfront and agency lines. The SparkToro-led plan is the
     direct and creator slice.
3. **Quota, reuse and ceiling.** Call `list_reports` (limit 50) and `get_quota`. State the ceiling in
   the plan line: at most 2 new reports this run (1 on the Spark plan).
4. **Mode.** Default to Quick on the Spark plan, or for budgets under $10K. State the plan.

## 3. Find and check the audiences

1. **Match reports** to the names or descriptions the user gave, and ask if two match. Confirm before
   `create_report`, then check status about every 10 s, up to 6 times. Still processing
   means slow, not failed: keep the same `report_id` and check again later. Never create another report
   because one is slow.
2. **Check each audience.** Pull `get_websites` (25) and `get_social` (25).
   - **Fit:** do the top results match the intended audience?
   - **Thin data:** is `pagination.total` small?
   - **Wrong side of the market:** are the top results sellers, service providers or staff rather than
     buyers? (Examples: brokers in an investor audience, fundraisers in a donor audience, developers
     in a player audience.) Note it, and weight buyer-side sources.
   - **Category peers:** flag competitors and same-category brands at the top of websites.
3. **Familiarity:**
   - **Report built from the user's own followers or brand,** with the user's site or accounts near
     the top: paid spend aimed there mostly reaches people who already know them. Aim paid spend at a
     colder audience, and suggest an adjacent report (a peer's followers, a competitor's users, fans
     of comparable products). If the report ceiling is already reached, recommend the adjacent
     audience as a next step instead of building it.
   - **Report built from comparable products, a category or job titles:** this is a cold audience, so
     say in one line that the familiarity check doesn't apply.

## 4. Pull the data

Start the slow sections first. Page in 50s to the data guide's cutoffs. Finish and summarize one report
before starting the next.

| Call | Max | Used for |
| --- | --- | --- |
| `get_bio_keywords` | 40 | Messaging (run the noise check) |
| `get_search_keywords` | 40 | Messaging fallback and intent |
| `get_networks` | 15 | `change` decides paid social |
| `get_websites` (default mode, to the cliff); then compare mode (limit 250, paging with `offset` until every shortlisted domain is found) to read `change` for the shortlist | 75 | Placements and their over-index |
| `get_podcasts` | 30 | Guest tour and sponsorship candidates |
| `get_youtube` | 25 (50 if YouTube matters) | Creators (active ones only; tag official channels) |
| `get_reddit` | to affinity 30 | Ad targeting and communities |
| `get_social` | 75 | Newsletter writers, creators, partners, press |
| `get_demographics` | one report only, unless the audiences clearly differ | Who they are (apply the cleaning rules) |

If two reports overlap heavily, pull the full set for one and only `get_networks` and `get_websites`
for the other.

## 5. Choose the channels

### General rules

- **Concentrate the money.** 2–3 paid channels get most of the budget, plus a 15–20% reserve for the
  winner.
- **Free first:**
  - a founder guest tour (podcasts and YouTube) instead of paid podcast ads
  - the email list on launch day
  - the user's own podcast or channel
  - a PR team pitching enthusiast and trade press as earned coverage
- **Pay for social ads only on networks with a positive `change`.** Use networks with a negative
  `change` organically, or skip them.
- **Separate ads from organic.** Ads can target communities whose rules ban promotion. Plan organic
  posting with plan-my-reddit-strategy's rules-first approach.
- **Respect minimums.** If one placement could use most of a line, get a quote, and skip it if the quote
  is over that line.
- **Put shared channels first:** placements that appear in every report.
- **Merge duplicates** across sections before choosing.

### Leave out of paid buys

- YouTube channels with no upload in about 12 months (confirm those at 9–12 months)
- official brand, studio, publisher and media channels (these go to PR or partnerships)
- platforms as domains (substack.com, beehiiv.com, medium.com)
- the people or brand the audience was built around
- mainstream press as a paid line (it stays on the free PR list)
- any channel whose ad policy bans the category (regulated profiles)

### Platform gaps

If Twitch, TikTok, Instagram or LinkedIn over-index but SparkToro lists no creators there, the plan can
still budget for them. Say that creators must come from the platform's own category pages or creator
marketplace, and mark the line "quotes needed". Never invent creator names.

### Rules by vertical

Look up current benchmarks to confirm these.

| Vertical | Usually strong | Usually weak | Primary metric |
| --- | --- | --- | --- |
| B2B or SaaS | Niche newsletters, podcasts (guest and host-read), LinkedIn if `change` > 0, search, community | Broad consumer social | Cost per lead or demo, then pipeline |
| Small B2B buyer group | Trade publications, associations, events, direct outreach | Paid social | Cost per qualified meeting |
| Consumer or DTC | Meta, TikTok or Pinterest where they over-index; creators; newsletters; retail media (Amazon Ads) if sold on retailers | Under-indexing networks | CPA and ROAS |
| Premium consumer | Enthusiast media, reviewers, newsletters; retail media if sold on retailers | Broad reach | CPA over a longer window |
| Mobile app | Install ads on over-indexing networks, creators | Desktop-only | Cost per install, day-7 retention |
| Game (PC or console) | Reddit Ads, YouTube and Twitch creators, platform festivals, enthusiast press via PR | X ads | Cost per wishlist; wishlist-to-sale at launch |
| Local or service | Local search, local newsletters and media, community sponsorships | National placements | Cost per lead, call or booking |
| Nonprofit | Earned media, partners, email, platform nonprofit programs | Expensive broad reach | Cost per donor or sign-up |

## 6. Costs: always look them up and cite them

- **Search for benchmarks for this vertical** ("gaming Reddit Ads CPC", not "Reddit Ads CPC"), then open
  the page. A search snippet is not a source.
- **Cite each figure inline** with the publisher and date, and list every source in Sources.
- **Price creators** as SparkToro's average views × a cited sponsorship CPM. Show a range per creator.
- **Convert each benchmark into what the money buys,** for example "$9,000 at $1–$2 per wishlist is
  about 4,500–9,000 wishlists". No revenue forecasts.
- **Take event and platform deadlines from the official source,** not a blog.
- **Check the arithmetic:** lines sum to the budget, percentages to 100, and ranges are consistent. Run
  it in code if you can.

## 7. Messaging

1. **Run the résumé-noise check on bio keywords.** If they fail, say so, and build segments from
   subreddits, websites, search keywords and podcast categories.
2. **Segment** by the words or communities the audience uses. For each segment, give the evidence, an
   angle and a draft hook.
3. **Label the hooks as drafts.** For regulated categories, keep claims out of the hooks and flag them
   for compliance.

## 8. Measurement and timeline

- **Tracking:** a UTM link per placement, creator and ad, plus unique codes or landing pages where
  possible. Note where platform attribution undercounts.
- **One decision metric,** from the vertical table. For free signups or wishlists, also track
  conversion to paid.
- **A decision point at the end of week 3** (or about halfway through a longer period):
  - cut any channel costing more than 2× the best one per result, or above a cited stop threshold
  - move the reserve to the winner
- **A week-by-week timeline,** relative to the launch or event date. If the product has already
  launched, plan a post-launch push.

## 9. Output: a plan document

Title it "[Product]: [Budget, in the market's currency] [Goal] Plan". Under the title, put one
short line: the date, the market and the business profile. Then these sections:

1. **Summary:**
   - the recommendation in one sentence
   - the 3 bets that matter most
   - the free channels
   - what to skip
   - assumptions, if any
2. **Who we're selling to:**
   - how each report was built, and the familiarity result
   - cleaned demographics
   - a networks table with the index for each and its use (paid, organic or skip)
3. **Budget allocation:** a table with columns Channel, Budget (and %), What it buys, and Cost basis
   (with the cited link).
4. **Channel shortlist:**
   - a table of named targets, each with its SparkToro evidence (creators with average views, last
     upload and estimated cost)
   - a "left out and why" list
5. **Messaging:** a table of segment, evidence, angle and draft hook.
6. **Measurement and timeline.**
7. **What to verify before spending:**
   - real quotes
   - ad account owners
   - approvals
   - official deadlines
   - unit economics (cost per result × conversion rate vs. margin)
   - whether the channels are still active
   - a compliance check for regulated categories
8. **Audience digest** and **Sources.**

If your document tool supports comments, leave one asking the user to confirm the biggest assumption.
Otherwise, put that question at the top of the summary.

## 10. Self-check before delivering

- [ ] No addresses or personal details copied; the currency matches the market.
- [ ] Dates are written for the reader ("Dec 13, 2026"). Report IDs appear only in the audience digest.
- [ ] Repeated fields are in tables, the digest is a table, and only CSV data is in a code block.
- [ ] Wrong-side-of-market results, category peers and competitors are flagged and kept out of
      recommendations.
- [ ] Every price shows its date. Anything over 24 months old is marked outdated.
- [ ] Websites were paged to the cliff, not a fixed cutoff. Generic tools and platforms are dropped.
- [ ] The budget lines sum to the total, percentages to 100, and "what it buys" ranges match the
      benchmarks.
- [ ] Every cost cites an opened page and its date. There are no revenue or ROI forecasts.
- [ ] Deadlines come from official sources.
- [ ] Inactive, official, platform and banned-category channels are excluded. Platform gaps are marked
      "quotes needed".
- [ ] The business profile and budget-size rules are applied, and the compliance check is present for
      regulated categories.
- [ ] No more than 2 new reports were created (1 on the Spark plan); further audiences are listed as
      next steps.
- [ ] The audience digest is included.

## Example (abridged allocation row)

| Channel | Budget (%) | What it buys | Cost basis |
| --- | --- | --- | --- |
| Reddit Ads, cozy and roguelite subreddits | $9,000 (36%) | ~4,500–9,000 tracked wishlists at $1–$2 each | Steam Page Analyzer, Oct 2026 (linked) |

## 11. Reply

Give the budget split in 3–4 lines, and what the run surfaced: familiar audiences, dead or official
channels, missing rates, platform gaps, compliance flags. Then ask what doesn't match what the user
knows about their audience.

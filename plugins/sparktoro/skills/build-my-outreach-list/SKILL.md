---
name: build-my-outreach-list
description: Build a tiered earned-media and creator outreach list from SparkToro audience data - journalists and publications, newsletters and blogs, podcasts for guest spots, YouTubers and social creators the target audience actually follows - each with a public contact path, recent relevant coverage and a pitch angle, delivered as a spreadsheet plus pitch templates. Use when a marketer asks for a media list, PR list, pitch list, influencer or creator list, podcast guest list or outreach list. Not for buying sponsorships or ads (use find-my-direct-ad-buys). Requires the SparkToro connector.
---

# Build my outreach list

Make a ranked list of the people and outlets worth pitching for one story or goal. It covers press,
newsletters and blogs, podcasts, YouTube channels and social creators, ranked by how much the target
audience pays attention to each. Every row has a public contact path, a recent relevant piece and a
pitch angle.

*Version 1.5 · 2026-12-14*

## Critical rules (always apply)

1. **Confirm before creating reports.** Never call `create_report` without the user's yes in this
   conversation. State the cost first. Unattended runs (a scheduled task, a "don't ask me" instruction, or no way to get a reply this turn) use existing reports only, unless the user
   approved new ones in advance.
   - **Slow is not failed.** A report still processing keeps its `report_id`; never create another
     because one is slow. Only a `failed` status justifies a retry, and that still needs a yes.
   - **Check older reports too.** If no report on the first `list_reports` page fits, page with `scroll`
     until one does or `scroll` is null. Only then propose a new one.
   - **One replacement per audience, at most.** If the replacement still doesn't fit, use the better
     report, flag the issue, and continue.
2. **Coverage is US, Canada and UK only.** For any other market, say so at the start. Offer clearly
   labeled proxy data, or web research only.
3. **Never invent** a number, date, contact or source. Write "not found" or "verify" instead.
4. **Contacts:** record only details published for business use. Never guess or construct email
   addresses, and never profile private individuals. Follow anti-spam and privacy law for cold email
   (CAN-SPAM, CASL, UK GDPR and PECR).
5. **Show the evidence.** Every row cites its SparkToro affinity or rank. Include the
   audience digest in the pitch-template document.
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

- **Requires the SparkToro connector (MCP) and web search.** Without web search, the list still ranks
  targets, but the contact and recent-coverage fields are marked "verify".
- **Read `references/sparktoro-data-guide.md` and `references/business-types.md`** once per session if
  you can.
- **Reports:** 0–1. Reuse the client's audience or its audience digest.
- **Modes:**
  - **Quick:** 20 targets, with the top 10 researched in depth. About 10 minutes.
  - **Full:** 40 targets, all researched. About 20–30 minutes.

  Both times are rough.

## 1. Intake

Ask in one round:

1. **The story or ask:** the announcement, launch, data study or expert angle, plus any embargo date.
2. **The goal** (pick any):
   - earned coverage
   - podcast guest spots
   - creator partnerships (gifted, or paid but negotiated directly)
   - reviews
3. **The audience:** an existing report or digest, or who should hear about this. Include the market
   (critical rule 2), plus the main competitors, so they can be excluded.
4. **The mix:** press, newsletters and blogs, podcasts, YouTube, social creators. The default is all of
   them.

## 2. Preflight: fit, quota and mode

1. **Fit.** Apply the business profile from `business-types.md`.
   - **Local:** local news, local newsletters, community sites and local creators. Drop national press
     unless the angle is national.
   - **Small B2B buyer group:** trade publications, association newsletters, and the event speaker or
     press lists you find through web research.
   - **Regulated categories:** check each creator's and outlet's policy on the category.
   - **Sensitive communities:** prioritise trusted community media and organisations.
2. **Quota and reuse.** Call `list_reports` and `get_quota`.
3. **Mode.** Default to Quick unless the user asked for a full list. State the plan.

## 3. Audience and check

Reuse a report or digest that fits. Otherwise create one with a people prompt after the user says yes,
and check status about every 10 s, up to 6 times. Still processing
means slow, not failed: keep the same `report_id` and check again later. Never create another report
because one is slow.

Check the audience: pull `get_websites` (25) and `get_social` (25) and confirm the top results fit. If
they don't, propose a better prompt. Create at most one replacement; if it still doesn't fit, use the
better of the two, flag it, and continue.

## 4. Pull the candidates

Page in 50s to the data guide's cutoffs, and skip any type the user excluded.

| Call | Max (Quick / Full) | Candidate type |
| --- | --- | --- |
| `get_press` | 50 / 100 | News outlets and trade publications |
| `get_websites` | 50 / 150 | Niche sites, blogs, newsletters, communities |
| `get_podcasts` | 25 / 75 | Podcasts for guest spots |
| `get_youtube` | 25 / 75 | YouTube channels |
| `get_social` | 75 / 150 | Journalists, newsletter writers, creators and experts |
| `get_networks` | 15 | Which platforms deserve creator outreach |

## 5. Merge and filter

1. **Merge duplicates** across sections into one entity (for example a site, its X account and its
   founder's account). Keep the strongest affinity and note "appears in N sections".
2. **Remove these:**
   - **Platforms as publishers:** substack.com, medium.com, beehiiv.com, youtube.com, reddit.com. A
     specific newsletter on one of those platforms is fine.
   - **The client and direct competitors.**
   - **Inactive sources:**
     - YouTube channels with no upload in about 12 months
     - YouTube channels at 9–12 months, unless they're confirmed active
     - podcasts with no episode in about 6 months (check by web search)
   - rows with missing data (0 views, no date): mark "unknown: verify"
   - for `uk` and `ca`, shows and creators that aren't from that country, unless they're labeled
   - **Off-topic, high-affinity sources** when the goal is coverage. Keep them for creator goals.
3. **Tag official channels** (brand, studio, publisher or media-company accounts) as "official". Keep
   them only as partnership targets.
4. **Platforms with no SparkToro creator list.** If `get_networks` shows TikTok, Instagram, Twitch or
   LinkedIn over-indexing, add a "find creators on [platform]" note with suggested search terms. Don't
   invent creator names.

## 6. Research each target

Go in order of affinity and stop at the mode's depth. Use web search, and open each page you use.

1. **Contact path.** Look for a published business route:
   - a contact page or tips line
   - a pitch or guest-booking form
   - a "work with me" or press page
   - a media kit
   - a listed editorial email
   - the outlet's stated pitch policy

   If none exists, write "no public path; try [route]".
2. **Who to pitch.** At a publication, the writer covering this beat, taken from recent bylines. For a
   podcast or channel, the host.
3. **A recent relevant piece** from the past 6 months, with its link and date.
4. **Format fit:**
   - press: news, feature, data story or op-ed
   - podcasts: a guest interview
   - creators: a review, a gifted product, or a collaboration
5. **Reach,** from SparkToro: visits, subscribers and average views, followers, or episodes. Label the
   unit.

## 7. Score and tier

Score each target 1–5 on affinity, story fit, reachability and reach. Add +1 for appearing in several
sections, and +1 for a rising `trend_6mo`.

- **Tier 1:** about the top 10. Pitch personally.
- **Tier 2:** the next 15–20. A personalized template.
- **Tier 3:** the rest.

## 8. Output

### 8a. A spreadsheet

Columns, in order:

1. Tier
2. Name
3. Type
4. URL
5. Person to pitch
6. Audience affinity or rank
7. Sections it appears in
8. Reach (with its unit)
9. Last active
10. Contact path (link)
11. Recent relevant piece (title, link, date)
12. Pitch angle
13. The ask
14. Status (left blank)

Sort by tier, then by score. In a notes area, add the report's name and date, the prompt, the
business profile, the platform gaps, and the anti-spam reminder.

### 8b. A pitch-template document

- One template per type in the list, each under 150 words, using placeholders and leading with why
  this outlet's audience cares.
- A send order. For example: Tier 1 press under embargo, then podcasts (they book weeks ahead), then
  creators.
- The audience digest.

## 9. Self-check before delivering

- [ ] No addresses or personal details copied; the currency matches the market.
- [ ] Dates are written for the reader ("Dec 13, 2026"). Report IDs appear only in the audience digest.
- [ ] Repeated fields are in tables, the digest is a table, and only CSV data is in a code block.
- [ ] Wrong-side-of-market results, category peers and competitors are flagged and kept out of
      recommendations.
- [ ] Every price shows its date. Anything over 24 months old is marked outdated.
- [ ] Websites were paged to the cliff, not a fixed cutoff. Generic tools and platforms are dropped.
- [ ] No guessed emails; every contact path links to a published page.
- [ ] Every "recent piece" has a real link and a date from the past 6 months, or reads "not found".
- [ ] Duplicates are merged; inactive, platform and competitor entries are removed; official channels
      are tagged.
- [ ] Platform gaps are noted, and no creator names were invented.
- [ ] Every row cites its SparkToro evidence; the audience digest is included.

## Example (abridged row)

| Tier | Name | Type | Person | Affinity | Sections | Reach | Last active | Contact path | Recent piece | Angle |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | rogueliker.com | Niche site | Site editor | 84 | websites + social | 214K visits/mo | Nov 2026 | /contact page | "Best roguelites of 2026" (Oct 2026) | First look at the shop-building loop |

(The values are illustrative of the format.)

## 10. Reply

Give the counts by tier and type, the top 3 targets and why, and any gaps: platforms without creator
lists, or targets with no public contact path.

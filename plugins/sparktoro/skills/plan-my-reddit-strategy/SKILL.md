---
name: plan-my-reddit-strategy
description: Plan a Reddit marketing strategy from SparkToro data - choose the 3-6 subreddits where the target audience actually is and a brand can participate, research each one's rules and unwritten norms on self-promotion, and produce post and comment ideas plus a 30-day participation plan that avoids being flagged as spam, with optional Reddit Ads targeting. Use when a marketer asks which subreddits to use, how to market on Reddit, or for Reddit content ideas. Not for a full multi-channel budget (use plan-my-marketing-budget). Requires the SparkToro connector.
---

# Plan my Reddit strategy

Pick the subreddits worth a brand's time, learn each one's written rules and unwritten norms, and give
the marketer content ideas and a 30-day plan built on their real expertise. The goal is participation
that earns trust, not posts that get removed.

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
2. **Coverage is US, Canada and UK only.** For other markets, say so. Reddit is global, but SparkToro's
   subreddit affinity reflects the report's country. Offer clearly labeled proxy data.
3. **Never invent** subreddit rules, member counts or sources. Unverified rules are marked "rules not
   verified".
4. **Never recommend** vote manipulation, buying accounts, using several accounts to boost a post,
   undisclosed brand posting, or asking for upvotes.
5. **Show the evidence.** Cite SparkToro affinity and members for every subreddit. Include the
   audience digest.
6. **Pull without stopping to ask.** Running this skill counts as the user naming the SparkToro
   sections below.
7. **No audiences of minors.** Don't plan participation aimed at under-18 communities.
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

- **Requires the SparkToro connector (MCP) and web access** to read subreddit rules.
- **Read `references/sparktoro-data-guide.md` and `references/business-types.md`** once per session if
  you can.
- **Reports:** 0–1.
- **Modes:**
  - **Quick:** research 6 candidates and shortlist 3. About 10 minutes.
  - **Full:** research 12 candidates and shortlist 3–6, plus a 30-day plan. About 20 minutes.

  Both times are rough.
- **Reddit often blocks automated page fetches.** Step 5 has fallbacks; never skip the rules check.

## 1. Intake

Ask in one round:

1. **The product and who it's for,** or an existing report or digest. Include the market.
2. **The goal:**
   - awareness
   - feedback and research
   - traffic or signups
   - beta users
   - reputation (answering questions about the brand)
3. **Real expertise.** What can the person posting genuinely teach or share?
4. **The account:**
   - personal or brand
   - roughly how old it is, and roughly how much karma
   - whether they'll disclose their affiliation (strongly recommended)
5. **Time per week,** and an optional Reddit Ads budget.

## 2. Preflight: fit, quota and mode

1. **Fit.** Apply the business profile from `business-types.md`.
   - **Local:** prioritise city and region subreddits, and check each one's local-business rules.
   - **Regulated categories:** many subreddits ban them outright. Check the rules before recommending
     any subreddit, and note Reddit's ad policies for the category.
   - **Sensitive communities:** prefer partnering with community moderators, or listening only.
   - **B2B:** expect smaller, stricter professional subreddits, where expert comments outperform posts.
2. **Quota and reuse.** Call `list_reports` and `get_quota`.
3. **Mode.** Default to Quick for new accounts, or when time is under 2 hours a week. State the plan.

## 3. Audience and check

Reuse or create a report (after a yes), and check status about every 10 s, up to 6 times. Still processing
means slow, not failed: keep the same `report_id` and check again later. Never create another report
because one is slow. Check the
audience with `get_websites` (25) and `get_social` (25).

## 4. Pull the data

| Call | Max | Used for |
| --- | --- | --- |
| `get_reddit` | page in 50s to affinity 30; at most 100 | Candidate subreddits |
| `get_prompts` | all, about 20 (start early) | Questions the audience brings to AI, as post topics |
| `get_search_keywords` | 40 (start early) | Topics they look up |
| `get_bio_keywords` | 30 (start early) | Their language. Skip it if it fails the résumé-noise check |
| `get_networks` | 15 | Reddit's `change` for this audience, which sets how much effort to recommend |

If Reddit under-indexes for this audience (negative `change`), say so up front. Recommend a smaller
effort, focused on listening and reputation.

## 5. Choose the subreddits and research them

1. **Drop the misfits:**
   - piracy, meme and circlejerk subreddits
   - off-domain subreddits
   - the user's own brand subreddit
   - industry-insider subreddits, when the target is consumers (for example r/gamedev for players)
2. **Pick candidates** (6 in Quick mode, 12 in Full). Take the highest affinity first, mixed across
   sizes. The sweet spot is usually 10K–500K members with affinity of 60 or more. Subreddits with
   millions of members are hard to stand out in and are usually strict.
3. **Get the rules.** Try these in order, and record which worked:
   1. Fetch `https://www.reddit.com/r/NAME/about/rules` or `https://old.reddit.com/r/NAME/about/rules`,
      and the wiki at `/r/NAME/wiki/index`.
   2. If you have a browser on the user's computer, open the subreddit's rules page there.
   3. Web search "r/NAME rules self promotion" and "r/NAME weekly self-promotion thread". Use what
      the search results show, marked "unverified (search)". **Never open third-party Reddit mirrors
      or front-ends** to get around a block.
   4. Ask the user to paste the rules from the subreddit's sidebar, or to confirm the search-sourced
      ones. Until they do, mark it "rules not
      verified" and score its promotion tolerance as unknown.
4. **Record for each subreddit:**
   - self-promotion policy: banned, megathread only, allowed with disclosure, or a ratio guideline
     (many still cite about 9 non-promotional contributions for every 1 promotional)
   - account-age or karma gates
   - required flair or formats, and banned post types
   - AMA and showcase rules
   - link rules
5. **Learn the unwritten norms.** Search for the past year's top posts and read 5–10 titles and their
   comment tone. Note the formats that do well, what gets called out (marketing, vague brags,
   AI-sounding text), and the recurring questions.
6. **Score each 1–5** on:
   - audience fit (affinity and topic)
   - promotion tolerance
   - strictness and gates
   - room for this expertise
   - whether this account can post there today
7. **Shortlist:**
   - **Participate:** 3 in Quick mode, 3–6 in Full.
   - **Read only:** 2–3 high-fit subreddits that are too strict to post in yet.

## 6. Content ideas

For each participating subreddit, give 3 ideas in Quick mode or 4–6 in Full. Base them on the user's
expertise plus the audience's prompts, search topics and the subreddit's recurring questions. For each
idea:

- **Format:** a comment pattern, a text post, a data or case-study post, an AMA, or a showcase entry.
- **Working title,** written for that subreddit, not as an ad.
- **What value it gives** without needing a click.
- **Where the brand can appear:** a disclosed mention, a profile link, a megathread, or nowhere.
- **Risk:** low, medium or high, and why.

Label every title as a draft for the user to rewrite in their own voice. AI-sounding posts get flagged
fast.

## 7. The 30-day plan (Full mode, or on request)

Size it to the user's hours:

- **Week 1:** set up and listen. Write an honest profile that discloses the affiliation. Read top posts.
  Leave 5–10 useful comments with no links.
- **Week 2:** keep commenting, and answer recurring questions in depth.
- **Week 3:** the first value post in the most tolerant subreddit, plus megathread entries.
- **Week 4:** a second value post, or an AMA where it's allowed and the account has standing. Then
  review what landed.

For new or low-karma accounts, push everything back a week and lean on comments.

## 8. Optional: Reddit Ads

Keep ads separate from organic participation. Ads can target any shortlisted or read-only subreddit
without touching community rules. Recommend ads only if `get_networks` shows Reddit over-indexing and
the category is allowed under Reddit's ad policy.

Look up current Reddit Ads benchmarks for the user's vertical, open the page, cite it, and convert the
budget into what it buys. Don't forecast results.

## 9. Output: a Reddit playbook document

Title it "[Brand]: Reddit Playbook". Under the title, put one short line: the date, the market
and the business profile. Then these sections:

1. **Summary:** the shortlist, the rule that matters most, and the first action this week.
2. **Subreddit scorecard:** a table of subreddit, members, affinity, the five scores, decision, and the
   self-promotion policy.
3. **Rules digest:** a table with one row per subreddit, with the rules' source (fetched, searched or pasted) and the date
   checked.
4. **What works there.**
5. **Content ideas:** a table per subreddit of working title, format, value, brand mention and risk.
6. **30-day plan** (Full mode).
7. **Red flags and recovery:** if a post is removed, message the mods politely and never repost.
8. **Optional: Reddit Ads,** with cited costs.
9. **Audience digest** and **Sources.**

## 10. Self-check before delivering

- [ ] No addresses or personal details copied; the currency matches the market.
- [ ] Dates are written for the reader ("Dec 13, 2026"). Report IDs appear only in the audience digest.
- [ ] Repeated fields are in tables, the digest is a table, and only CSV data is in a code block.
- [ ] Wrong-side-of-market results, category peers and competitors are flagged and kept out of
      recommendations.
- [ ] Every price shows its date. Anything over 24 months old is marked outdated.
- [ ] Websites were paged to the cliff, not a fixed cutoff. Generic tools and platforms are dropped.
- [ ] Every shortlisted subreddit's rules are marked fetched, browser, unverified (search), pasted
      or not verified.
- [ ] No mirror or front-end sites were used.
- [ ] No advice breaks Reddit's sitewide rules or a subreddit's rules.
- [ ] Industry-insider and off-domain subreddits are excluded for consumer targets.
- [ ] Every content idea is labeled a draft, and none needs a link to give value.
- [ ] Ad costs are cited, and no results are forecast.
- [ ] The audience digest is included.

## Example (abridged scorecard row)

| Subreddit | Members | Affinity | Fit | Promo | Strictness | Expertise | Can post | Decision | Policy |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| r/roguelites | 126K | 96 | 5 | 3 | 3 | 4 | 5 | Participate | Dev posts allowed with flair; 1 per week (fetched Nov 2026) |

(The values are illustrative of the format.)

## 11. Reply

Give the shortlist with one line of reasoning each, the biggest risk, and the first three actions.

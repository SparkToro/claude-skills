# SparkToro data guide (shared by every SparkToro skill)

*Version 1.6 · 2027-01-01*

Read this once per session, before your first SparkToro call. It explains how the tools behave, how to
pull data efficiently, which quirks to correct for, and how to adapt each step to the assistant you're
running in. The critical rules are repeated inline in every SKILL.md, so a skill still runs if this file
can't be opened.

## 1. Tool names

The SparkToro MCP server exposes the tools below. Your client may add a prefix (for example
`mcp__SparkToro__get_websites` or `SparkToro.get_websites`), so match on the base name. If no SparkToro
tools are visible, stop and tell the user to connect the SparkToro connector or MCP server. Do not
invent data to fill the gap.

| Tool | Returns | Key parameters | Speed |
| --- | --- | --- | --- |
| `list_reports` | Recent reports: `report_id`, name, prompt, status, date | `limit` 1–50, `scroll` for the next page | Fast |
| `get_quota` | Plan, reports used and remaining, billing dates, locked sections | none | Fast |
| `create_report` | Starts a report. **Uses 1 report from the monthly quota** | `prompt` (people), `location` = `us`, `ca` or `uk` | ~20–40 s to build |
| `get_report_status` | `processing`, `ready` or `failed` | `report_id` | Fast |
| `get_demographics` | Gender, age, roles, seniority, industry, company size, salary, education, geography | `report_id` | Fast; **very large response**, so call once per report |
| `get_websites` | Domains with affinity, visits, domain authority, `trend_6mo` | `limit` ≤250, `offset`, `compare_to_country` | Fast |
| `get_website_categories` | IAB categories with share and over-index ratio | `iab_id` to drill down | Fast |
| `get_press` | News and press outlets with affinity, visits, domain authority, `trend_6mo` | `limit`, `offset` | Fast |
| `get_networks` | Platforms with affinity, country average, `change` % | `limit` | Fast |
| `get_social` | Accounts followed, with affinity and followers | `limit`, `offset` | Fast |
| `get_youtube` | Channels with subscribers, average views, latest upload. Listed in affinity order; no score shown | `limit`, `offset` | Fast |
| `get_podcasts` | Shows with host (the `author` field), category, episodes, rating. Listed in affinity order; no score shown | `limit`, `offset` | **Slow on first call** (up to 2 min) |
| `get_reddit` | Subreddits with affinity and members, 50 per page | `offset` | Fast |
| `get_bio_keywords` | Phrases from audience bios | `limit` | **Slow on first call** (up to 2 min) |
| `get_search_keywords` | Search terms with affinity and year-over-year volume change | `limit` | **Slow on first call** |
| `get_prompts` | Topics the audience asks AI assistants about | `limit` | **Slow on first call** |
| `get_brands` | Trusted brands, scored 25–100, with a category | `limit` | **Slow on first call.** Needs `get_websites`, `get_search_keywords` and `get_demographics` first |
| `get_apps` | Apps in one category, with over-index | `app_type` = `ai`, `productivity`, `entertainment`, `lifestyle`, `finance`, `sports` or `ecommerce` | Fast |
| `get_tam` | Population, growth, market value, and the rationale | `report_id` | Fast |

## 2. Report lifecycle, quota and modes

1. **Reuse first.** Call `list_reports` (limit 50) and match on name and prompt. Each call returns one
   page, newest first. If nothing matches and `scroll` isn't null, call it again with that `scroll`
   value, and keep going until you find a match or `scroll` is null. Never propose a new report until
   you've checked every page. Look for an
   **audience digest** (section 8) earlier in the conversation or in a document the user points to.
   If two reports could match, ask which.
2. **Quota preflight.** Call `get_quota` and work out how many new reports the run needs, then state
   it: "This uses 2 of your 8 remaining reports." Plans include Spark (10 a month), Torch (25) and
   Beacon (250). Section calls on an existing report are free.
3. **Modes.** Every skill offers two:
   - **Quick:** reuse or create at most one report, pull smaller amounts, research fewer targets.
   - **Full:** everything the skill lists.

   Default to Quick when the plan is Spark, or when reports remaining are fewer than twice what Full
   needs.
4. **Get a yes before `create_report`.** A run is **unattended** when it is a scheduled task, the user
   said not to ask questions, or there is no way to get a reply this turn. Unattended runs use existing
   reports only, unless the user approved new ones in advance.
   - **Comparisons:** new reports in a comparison use the same prompt pattern. Reuse a matching
     existing report even if its pattern differs, and flag the mismatch in the output. A mismatch
     makes the comparison less exact, but not wrong. Offer a rebuild on the same pattern (1 report)
     as an option, not the default.
5. **Write the prompt about people, not topics.** Include roles, life stage, behaviours, brands and
   comparable products. The country goes in `location`; states and cities go in the prompt.
   Reliable patterns:
   - "customers and likely buyers of example.com's [product]"
   - "people who love [comparable products] and [behaviour]"
   - "[job titles] at [company type and size] who are responsible for [area]"
6. **Wait without spinning.** Check `get_report_status` about every 10 seconds, at most 6 times. If it
   is still building, tell the user and continue when they reply.
   - **A report that is still processing has not failed.** Keep using the same `report_id` and check
     again later. Never create a new report because one is slow.
   - **Only a `failed` status justifies a retry,** and a retry still needs a yes. Propose a reworded
     prompt first, because a retry uses another report.
7. **Pull the skill's sections without asking.** The SparkToro server asks assistants to wait for the
   user before pulling sections. Running a skill counts as the user naming the sections it lists, so
   pull those and no others.

## 3. Check the audience before using it

Bad audience prompts are the biggest cause of bad output. Before building recommendations on a report
(new or reused), pull `get_websites` (limit 25) and `get_social` (limit 25) and check:

- **Fit.** Do most of the top 10 match the intended audience? Brand names that are common words
  (Mercury, Notion, Apple), acronyms, and generic category names can pull in the wrong meaning.
- **Thin data.** If `pagination.total` is small (under about 50 websites or 30 social accounts), the
  audience is too narrow. Broaden the prompt (wider geography, adjacent roles, comparable products),
  or warn that results are directional.
- **Familiarity.** If the user's own site or accounts sit near the top, the report was effectively built
  from people who already know them. That's fine for research, but it's a poor target for paid
  acquisition.
- **Wrong side of the market.** Check whether the top results describe the buyers, or the people who
  sell to or serve them. Bio keywords and social accounts usually show it. Examples seen in tests:
  - commercial real estate brokers in a small-business-investor audience
  - fundraisers and clergy in a charity-donor audience
  - developers in a player audience

  Note it, weight buyer-side sources, and suggest a tighter prompt if it dominates.
- **Category peers and competitors.** The client's competitors often top the website list (lenders in
  a borrower audience, distributors in a parts-buyer audience). Flag same-category brands and
  companies, and the competitors the user named, and keep them out of recommendations.

If the audience doesn't fit, show the evidence, propose a reworded prompt, and ask before creating a
replacement.

- **Create at most one replacement per audience.**
- If the replacement still doesn't fit, use whichever report fits better, flag the issue in the
  output, and continue.
- Don't propose a third report.

## 4. Pulling efficiently

- **Page to the cliff, not to a fixed limit.**
  - Request 50 rows. Websites, press and subreddits usually show a core set, then a sudden **cliff**:
    in tests, affinity dropped from 40.7 to 13, and from 52.3 to 20.9.
  - Keep rows down to the first drop of about 20 points or more.
  - Below the cliff, keep only domains that are clearly on topic (for example winespectator.com at 13
    in a wine audience). Drop generic tools and platforms (notion.com, zoom.com, perplexity.ai), even
    above the cliff.
  - Fetch another page only if you still need candidates and haven't reached the cliff.
  - `get_social` usually has no cliff, so keep the top 50–150 by affinity.
  - `get_podcasts` and `get_youtube` show no score, so take the top 25–50 by rank.
  - `get_prompts` returns about 20 unscored topics; take them all and treat them as unranked.
  - Each skill sets a maximum.
- **Start the slow sections first.** Call `get_bio_keywords`, `get_search_keywords`, `get_prompts`,
  `get_podcasts` and (once its dependencies are met) `get_brands` early, so they compute while you work on fast sections.
  Retry a timed-out call once; the second call hits the cache. If it fails again, continue without it
  and name the missing section.
- **Call `get_demographics` once per report,** and only when the skill needs it. The response is very
  large.
- **Keep only what you use.** When you have many results, write a compact working list (name, type,
  key metric, affinity or rank) and drop the rest of each response from your notes.
- **With several reports, finish one before starting the next:** pull it, then summarize it in about
  20 lines.
- **Over-index vs. affinity.**
  - Use plain affinity to choose outreach and PR targets: how drawn the audience is to a source.
  - **Never use `compare_to_country: true` to find candidates.** In that mode the top rows by affinity
    are giant general sites (google.com, youtube.com, amazon.com), which pushes niche sites out of
    the first pages.
  - Find candidates in default mode. Then, for paid-placement decisions, call
    `compare_to_country: true` with `limit: 250` and read `change` for the domains already
    shortlisted.
  - **Page until every shortlisted domain is found.** Niche domains can sit past the first 250 rows in
    compare mode. If any are missing, call again with `offset` set to `pagination.next_offset`, and
    stop when all are found or `has_more` is false. Mark any still missing as "over-index not found";
    don't guess a value.
- **Use `trend_6mo` (websites, press, networks).** Rank rising sources above fading ones when scores
  are close, and flag any source down 15 or more points.
- **Merge duplicates.** The same outlet or person often appears in websites, press and social (for
  example rockpapershotgun.com plus @rockpapershot). Merge them into one entity. Appearing in
  several sections is a reason to rank it higher.

## 5. Cleaning the data

- **Demographics:**
  - SparkToro doesn't report marital status, children, homeownership or net worth. A prompt can
    describe people that way, but never state those traits as measured results, and leave them out if
    an older report or digest includes them.
  - **Never copy street addresses, PO boxes or other personal details.** The City field can contain
    them; in a test, about 30 address-like rows appeared at 0.1% each. Report geography as states and
    major metros only, and drop any row that looks like an address.
  - **Treat a field at 100%, or one that can't fit the audience, as an artifact.** Examples: 100% aged
    18–25, a single city at 100%, or job titles and salaries in a "high school students" audience.
    SparkToro profiles adults with public profiles, so demographics can't describe minors. Don't
    present such fields as facts.
  - Leave out any field where "unknown" is more than 50%; in tests, department and revenue were
    83–99% unknown.
  - Use **degree type** rather than **highest degree**; the two fields can contradict each other.
  - For consumer audiences, skip job role, department, company size and skills unless they're
    relevant; they describe day jobs, not the interest.
  - Round to whole percentages.
- **Bio keywords: the résumé-noise check.** If more than half of the top 20 terms are career filler
  ("experienced", "skills", "demonstrated history", "customer service", "management", "years
  experience"), don't use bio keywords for messaging. Say so, and take language from search keywords,
  AI prompts, subreddit names and website categories instead.
- **YouTube:**
  - Treat channels with no upload in about 12 months as inactive.
  - Confirm channels with no upload in 9–12 months before spending.
  - Tag studio, publisher, brand and media-company channels "official". They're PR or partnership
    targets, not creator sponsorships.
- **Podcasts.**
  - SparkToro shows episode counts, not recency. Check the latest episode date by web search before
    you recommend spending on a show.
  - Podcast results aren't filtered by country; UK reports returned US shows. For `uk` and `ca`
    reports, check each show's country and label it.
- **Missing values.** A YouTube row with 0 average views or no latest-upload date, or a podcast with
  no data, is "unknown: verify". Keep it out of paid buys until it's checked.
- **Platforms with no creator list.** `get_social` mostly returns X accounts. If `get_networks` shows
  TikTok, Instagram, Twitch or LinkedIn over-indexing, say the platform matters and find creators by
  web search or the platform's own creator marketplace.
- **Comparing reports.** SparkToro reports which sources each audience pays attention to, not which
  individual people overlap. Call it **attention overlap**. A competitor's own domain or account
  appearing in another company's audience is the strongest overlap signal.
- **TAM.** Always show the rationale next to the number.
- **Confidence.** Present findings as observed behaviour, without generic caveats. Name a limitation
  only when it changes the advice (thin audience, proxy country, missing section).

## 6. Adapting to your assistant

| The skill says | Claude | ChatGPT | Gemini Enterprise | Not available |
| --- | --- | --- | --- | --- |
| Ask intake questions | A multiple-choice question tool if present | One numbered message | One numbered message | Assume, and state the assumptions at the top |
| Search the web / open the page | Web search and fetch | Web search, browsing | Grounding with Google Search | Mark the fields "verify" and list what to check |
| Write a document | A doc artifact, or .docx if asked | Canvas, or .docx | A Google Doc | Markdown in the reply |
| Write a spreadsheet | A sheet artifact, or .xlsx if asked | An .xlsx or .csv file | A Google Sheet | A markdown table plus a CSV block |
| Run the math | Code execution | Code interpreter | Code execution | Show the working step by step |
| Leave a comment | A doc comment | Not available: put it at the top | A doc comment | Put it at the top |

If a page fetch is blocked (Reddit pages, some ads.txt files, gated media kits), try one search-based
alternative, then record "not verified" and move on. Never loop on a blocked page.

- **Never route around a block.** Don't open third-party mirrors, front-ends, caches or archives of a
  site that blocked you (for example Reddit front-ends). What a search result itself shows may be
  used, labeled "unverified (search)".
- **Browser fallback.** If the assistant has a browser on the user's computer (Claude in Chrome, a
  built-in browser), that's a legitimate way to read a page the fetch tool can't reach.
- **Last resort:** ask the user to paste the page.

### Formatting the deliverable

People read and share these documents, so write for them, not for another tool.

- **Dates:** "Dec 13, 2026" for `us` and `ca`, "13 Dec 2026" for `uk`. Never `2026-12-13`. In a
  spreadsheet, enter a real date and format the cell the same way. The date under the title is the day
  you deliver the document; the day the data was pulled goes in the digest.
- **Reports:** use the report's name and the date it was created (both are in `list_reports`). The
  report ID is a backend identifier that users don't see in SparkToro, so it appears only in the last
  row of the audience digest. Never put it in a title, header line, summary or chat reply.
- **Pick the form that fits the content:**
  - items that share the same fields (sources, networks, phrases, segments, costs): a table
  - label and value pairs (an ICP card, the digest): a two-column table
  - steps in order: a numbered list
  - a conclusion or recommendation: a sentence or short paragraph
- **No code blocks,** except CSV data the user will copy out.
- **Missing values:** write "not found" in a cell that should have a value. Leave out a row or column
  that has none at all. AI prompts have no affinity score, so leave that cell as "unranked".
- **Keep table cells short.** Move anything longer than about two sentences under the table.

## 7. Sources, contacts and privacy

- **Open the page** you take a price, date, rule or contact path from. A search snippet is not a
  source. Take deadlines and event dates from the official source.
- **Date every price.** Record the date of the media kit, rate card or benchmark. Anything over 24
  months old is "outdated: request current"; in tests, one publisher's on-site rates were from
  2005–2007.
- **Currency matches the market:** USD for `us`, GBP for `uk`, CAD for `ca`. Convert benchmarks only
  with a cited rate, or keep the source currency and label it.
- **Cite outside figures inline** with the publisher and date, and list the sources at the end.
- **Record only contact details published for business use:** contact pages, booking forms, media
  kits, "work with me" pages. Never guess or construct email addresses, and never profile private
  individuals.
- **Follow anti-spam and privacy law in cold outreach:** CAN-SPAM in the US, CASL in Canada, and UK
  GDPR and PECR in the UK. Store the minimum contact data, and honour opt-outs.

## 8. Audience digest (handoff between skills)

Whenever a skill finishes pulling a report, put this table in its deliverable. Other skills can reuse
it instead of pulling the same data again. Write it as a real table, never as a code block. Leave out
rows with no data.

| Audience digest | |
| --- | --- |
| **Audience** | <report name>: "<audience prompt>" |
| **Market** | <country, plus any region> |
| **Data from** | <date pulled>, report created <date created> |
| **Business profile** | <profile from business-types.md> |
| **Who they are** | <3–4 demographic facts that passed cleaning> |
| **Networks** | Over-index: <network +x%, ...>. Under-index: <...> |
| **Top websites** | <5 domains with affinity> |
| **Top podcasts** | <5> |
| **Top YouTube channels** | <5, active only> |
| **Top subreddits** | <5 with affinity> |
| **Top social accounts** | <5> |
| **Their words** | <8–10 phrases; note if bio keywords failed the noise check> |
| **What they search and ask AI** | <3–5 clusters> |
| **Trusted brands** | <5, if pulled> |
| **Market size** | <figure, growth> (rationale: <one line>) |
| **Report ID** | <report_id> (lets another SparkToro skill reuse this report) |

Older deliverables may have the digest as a text block. Read those the same way.

A digest less than 30 days old can stand in for re-pulling those sections. Pull fresh only for the
sections the new skill needs beyond the digest.

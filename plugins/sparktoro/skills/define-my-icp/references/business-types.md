# Adapting to the business (shared by every SparkToro skill)

*Version 1.4 · 2026-12-01*

At preflight, match the business to one or more profiles below. Apply the adjustments in every later
step, and name the profile in the deliverable and in the audience digest. Many businesses match two
profiles (for example local + regulated). Apply both, and where they conflict, the stricter rule wins.

## Coverage first

| Situation | What to do |
| --- | --- |
| **Market outside the US, Canada and UK** | Say it at the start: SparkToro data covers only these three countries. Offer one of two options: (a) use US, UK or Canada data as a **clearly labeled proxy**, if the user's market behaves similarly (for example Australia and the UK for English-language media); or (b) run the skill's web-research parts only. Never present proxy data as the user's market. |
| **UK or Canada** | Use GBP or CAD in every budget and price. Check that recommended podcasts and creators are actually from that country, since podcast results aren't filtered by country. |
| **Several countries** | One report per country, each with the same prompt. Compare them side by side, and don't merge their numbers. |
| **Very small or very new audience** (`pagination.total` small) | Broaden with adjacent roles, comparable products or wider geography. Label the results "directional". Lean more on web research. |

## Business profiles

**National consumer (B2C) or DTC**
- **Prompt:** "people who love [comparable brands or products] and [behaviour or intent]".
- **SparkToro covers well:** creators, podcasts, subreddits and networks.
- **Adjust:**
  - Skip job and company demographics.
  - Paid social only where `change` is positive.
  - If the product sells on Amazon or other retailers, add a **retail media** line (Amazon Ads,
    Walmart Connect). It's often the largest paid line.
- **Metric:** cost per acquisition (CPA) and return on ad spend (ROAS).

**Premium or considered purchase** (wine storage, chef's knives, travel lodges)
- **Prompt:** include willingness to pay ("will pay a premium for...").
- **Adjust:**
  - Favour enthusiast media, reviewers and newsletters over broad reach.
  - Allow for a longer consideration window: plan for 6–12 weeks, not a 2-week flight.
  - Use reviews and earned coverage heavily.

**B2B or SaaS (mid-market)**
- **Prompt:** job titles, seniority, company size and type, and what they're responsible for or buy.
- **SparkToro covers well:** podcasts, newsletters, social accounts, search and AI-prompt intent.
- **Adjust:**
  - LinkedIn only if `change` is positive.
  - Favour founder or expert guest spots and niche newsletters.
- **Metric:** cost per lead or demo, then pipeline.

**Small B2B buyer group or industrial** (aviation parts procurement, industrial pumps, enterprise
HR leaders)
- **Expect thin data.** Run the thin-data check.
- **Adjust:**
  - Trade publications, associations, trade shows and conferences usually beat social. SparkToro
    doesn't list events, so research them on the web.
  - Paid social is usually wasteful. Prefer trade-pub sponsorships, events and direct outreach.
- **Metric:** cost per qualified conversation or meeting.

**Local or multi-location business** (contractors, restaurants, clinics, florists)
- **Prompt:** put the metro, city or region in the prompt, for example "...in Houston and Fort Bend
  County".
- **Adjust:**
  - Expect thinner data.
  - Prioritise local news sites, local subreddits, local newsletters, community groups and
    sponsorships, and local search.
  - Drop national creators and national press unless the angle is national.
  - Do more web research for local outlets.
- **Metric:** cost per lead, call or booking.

**Ecommerce with many products**
- **Adjust:** pick one hero product or category per audience; don't build one audience for the whole
  catalogue. Run a separate report per major category if the categories' buyers differ.

**Mobile app**
- **Adjust:** use install-capable placements, and creators on over-indexing networks.
- **Metric:** cost per install, then day-7 retention.

**Game (PC or console)**
- **Prompt:** "players who love [comparable games] and wishlist upcoming indies".
- **Adjust:**
  - Use Reddit Ads, YouTube and Twitch creators, platform festivals (for example Steam Next Fest), and
    enthusiast press through PR.
  - X ads rarely work.
- **Metric:** cost per wishlist, plus wishlist-to-sale rate at launch.

**Two-sided marketplace or platform**
- **Adjust:**
  - Ask which side the work is for, and treat buyers and sellers (or hosts and guests, employers and
    candidates) as **separate audiences** with separate reports.
  - Note which side is the constraint; usually it's supply.

**Nonprofit or charity**
- **Adjust:**
  - Separate donors, volunteers and the people served; these are different audiences.
  - Goals are donations, recurring gifts, volunteer sign-ups or awareness, and budgets are often
    small.
  - Favour earned media, community partners and email.
  - Check platform policies on nonprofit and cause ads.

**Education** (universities, schools, edtech)
- **Students under 18:** never build an audience of minors. Build parents, counsellors or educators
  instead, and note any rules on marketing to minors.
- **An existing report built around minors:** use only its source lists (websites, social,
  podcasts), never its demographics, and propose an adult-buyer audience.
- **Edtech sold to schools:** treat as a small B2B buyer group (administrators and districts).

**Personal brand, creator, author, coach**
- **Prompt:** "fans of [comparable authors or creators]".
- **Adjust:**
  - Favour podcast guest spots, newsletter swaps, creator collaborations and community.
  - The person *is* the brand, so the familiarity check matters a lot.

**New category, with no comparable products**
- **Prompt:** build the audience around the problem or job to be done, for example "people who
  struggle to [problem] and currently [workaround]".
- **Adjust:** expect search and AI-prompt intent to matter more than brand affinity.

## Regulated and sensitive

| Profile | Adjustments |
| --- | --- |
| **Health, medical, supplements** | Flag claim rules for the user's compliance owner. Ad platforms restrict health targeting and claims. Never target by health condition. Use publications and creators who already cover the topic responsibly. |
| **Financial services, crypto, lending** | Flag disclosure rules (for lending, APR and fee disclosure). Ad platforms restrict credit ads: Meta's special ad category for credit limits targeting by age, gender and location, and Google requires financial-services verification in many markets. Check the current rules for each platform. If the audience is **financially vulnerable** (no steady income, debt-stressed), say so, recommend responsible framing, and exclude placements whose owners oppose the product (many personal-finance creators refuse debt products). Favour educational content. |
| **Alcohol-adjacent products** (wine storage, glassware, bar tools, wine education) | Not alcohol: alcohol ad bans may not apply. But the audience still skews 21+, and some creators and publishers apply alcohol rules to anything related. Check each seller; don't assume either way. |
| **Alcohol, cannabis, gambling, tobacco or vapes** | Age-gated. Many platforms and creators prohibit these, and the law varies by country and state. Check each channel's policy before recommending it. Never target under-age audiences. |
| **Political or issue advocacy** | Ad disclosure and verification rules apply on major platforms. Stay neutral in analysis, and never infer an individual's politics. |
| **Sensitive communities** (religion, LGBTQ+, ethnicity, health conditions) | Platforms limit targeting by these attributes. Describe communities respectfully, in their own terms. Recommend partnering with trusted community organisations and media rather than targeting individuals. Avoid stereotypes in messaging. |
| **Products used by minors** | Build the audience around the adult buyers (parents, educators). Never build an audience of under-18s. |

For any regulated profile, add to the deliverable a "Compliance check" item that names the rule areas
for the user's compliance owner to verify. Don't give legal advice.

## Budget size (for spend-related skills)

| Budget | Approach |
| --- | --- |
| **Under about $2,000** | One paid test channel at most, or free channels only (guest spots, PR, community, email). Say that a budget split across many channels can't produce a readable result. |
| **About $2,000–$250,000** | The skill's normal approach: 2–3 paid channels plus a reserve. |
| **Over about $250,000** | Also recommend programmatic, upfront or managed buys and agency support. SparkToro-led direct buys are one part of the plan, not all of it. |

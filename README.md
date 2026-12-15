# SparkToro skills

Official skills that run marketing work on SparkToro audience data: where any audience spends time online, which websites, podcasts, YouTube channels, subreddits and social accounts they follow, and what to do about it.

Each skill is a standard Agent Skills folder (a `SKILL.md` plus `references/`), so the same files work in Claude, ChatGPT, Gemini Enterprise and other assistants that support the format. You need a SparkToro account with the SparkToro connector connected.

## What's included

| Skill | What it does | New reports (Quick / Full) | Main output |
|---|---|---|---|
| `audience-research` | Builds a SparkToro report for an audience and digs into where they spend time online | 0–1 | Answers in chat |
| `define-my-icp` | Ideal customer profile from real audience data | 0–1 / 0–1 | ICP doc, ICP card, audience digest |
| `analyze-my-competitors` | Attention overlap, positioning, footprint, white space | 3 / up to 6 (minus reused) | Competitive analysis doc |
| `build-my-outreach-list` | Press, newsletters, podcasts, YouTubers and creators to pitch | 0–1 / 0–1 | Tiered sheet plus pitch templates |
| `plan-my-reddit-strategy` | Subreddit choice, rules research, content ideas, 30-day plan | 0–1 / 0–1 | Reddit playbook doc |
| `find-my-direct-ad-buys` | Sponsorships that ad platforms can't reach, with rate cards | 0–1 / 0–1 | Sheet plus a one-page summary |
| `prep-my-client-pitch` | Insights that win agency pitches, as slide-ready blocks | 1 / 2 | Deck-block doc plus chart CSVs |
| `plan-my-marketing-budget` | Where to spend $N over a period, with cited costs | 0–1 / 0–2 (Spark: 0–1) | Budget plan doc |

Run `define-my-icp` first for a new client. Its audience digest lets the other skills reuse the audience without spending more reports.

### Reports and modes

- Each new report uses one from your plan's monthly allowance. Looking at sections of an existing report is free.
- **Quick mode** uses at most one report and pulls less data. **Full mode** runs everything the skill lists. Skills default to Quick on the Spark plan or when reports are running low.
- Every skill checks your quota, says what a run will cost, and asks before creating any report. Scheduled or "don't ask me" runs only use existing reports.

## Requirements

1. A SparkToro account with the connector connected: `https://mcp.sparktoro.com/mcp` (use the full path). Setup: https://sparktoro.com/mcp
2. Web search or browsing turned on in your assistant. Without it, fields that need research are marked "verify".
3. Optional: code execution and a document or spreadsheet surface.

## Install

### Claude Code

```
/plugin marketplace add SparkToro/claude-skills
/plugin install sparktoro@sparktoro
```

The plugin includes every skill and the SparkToro connector. Then ask something like "Where do B2B SaaS founders hang out online?" or run `/sparktoro:audience indie game developers`.

To get updates: `/plugin marketplace update sparktoro`

### Claude.ai and Claude Desktop

1. Connect SparkToro: https://sparktoro.com/mcp
2. Download the skill zips from the [latest release](https://github.com/SparkToro/claude-skills/releases/latest), one per skill or `sparktoro-skills-all.zip` for the seven marketing skills.
3. In Claude, go to **Settings > Capabilities > Skills** and upload each skill's zip.

Uploaded skills don't update on their own. Download and upload again when a new release comes out.

### ChatGPT (Business and Enterprise)

Go to **Skills > Create > Upload from your computer** and upload each skill's zip. In Codex, copy the skill folder into your skills directory.

### Gemini Enterprise

Add the skill folder through your organization's Skill Registry or agent configuration, and attach the SparkToro MCP server to the same agent. Confirm the current steps with your admin.

### Other assistants

Cursor and other agents that support Agent Skills: copy the skill folder into the agent's skills directory.

Menu names vary by plan and version.

### For teams (Claude Code)

Add this to your project's `.claude/settings.json` so everyone who opens the project is offered the plugin:

```json
{
  "extraKnownMarketplaces": {
    "sparktoro": { "source": { "source": "github", "repo": "SparkToro/claude-skills" } }
  },
  "enabledPlugins": { "sparktoro@sparktoro": true }
}
```

## Contributing and support

Want to contribute a skill or improve one of these? Email support@sparktoro.com.

What changed in each release: [CHANGELOG.md](CHANGELOG.md).

## License

Apache License 2.0. See [LICENSE](LICENSE). Contributions are accepted under the same license.

---

## Maintainers

### Layout

```
.claude-plugin/marketplace.json     catalog of plugins
plugins/sparktoro/
  .claude-plugin/plugin.json        plugin metadata and version
  .mcp.json                         SparkToro connector
  skills/<name>/SKILL.md            one folder per skill
  skills/<name>/references/         copies of shared/references (see below)
  commands/<name>.md                slash commands
shared/references/                  source of truth for the shared reference files
scripts/                            zip build, version check, reference sync
```

### Shared references

`sparktoro-data-guide.md` and `business-types.md` are shared by the marketing skills. Edit them only in `shared/references/`, then run:

```
scripts/sync-references.sh
```

That copies them into every skill that uses them. Each skill keeps its own copy because an uploaded skill zip must be self-contained. CI fails if a copy drifts (`scripts/sync-references.sh --check`).

### Adding a skill

1. Create `plugins/sparktoro/skills/<name>/SKILL.md` with `name` and `description` frontmatter. If it uses the shared references, add a `references/` folder with them and run the sync script.
2. Test locally (below).
3. Add it to the table above and to `CHANGELOG.md`.

Keep test plans and run logs out of this repo: they contain real report IDs. `tests/` and `test-runs/` are git-ignored, and the zip build excludes them.

### Testing locally

```
claude plugin validate .
scripts/build-zips.sh
```

In Claude Code: `/plugin marketplace add ./path/to/claude-skills`, then `/plugin install sparktoro@sparktoro`.

### Releasing

1. Bump `version` in both `.claude-plugin/marketplace.json` and `plugins/sparktoro/.claude-plugin/plugin.json`.
2. Add the release to `CHANGELOG.md`.
3. Merge to `master`, then push a tag like `v0.2.0`. The release workflow checks the versions, builds the zips and publishes a GitHub Release with one zip per skill plus `sparktoro-skills-all.zip`.

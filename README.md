# Creator Skills Toolkit

Two Claude skills that share one trait most AI tools lack: **they refuse.**

- **Cold Outreach Engine** — writes B2B email / LinkedIn sequences, but **refuses to write** until you've researched the prospect (no signal → no email, just a research brief), and **refuses to fabricate** proof.
- **Academic Research Assistant** — turns a topic into a real research scaffold, but **refuses to invent citations** (every source is real) and **refuses to write the paper for you**.

Both are built around the same insight: what makes an AI tool worth paying for isn't that it writes *more* — it's that it **stops** when stopping is the right call.

## Why a bundle
| | Single | Bundle |
|---|---|---|
| Price | $9–$29 each | **$49–$99 for both** |
| Audience | sales / students, separately | anyone who writes for a living |
| The hook | "refuses slop" | "refuses slop, twice, one price" |

## What's inside
```
creator-skills-bundle/
├── .claude-plugin/marketplace.json       # lists both skills
├── skills/
│   ├── cold-outreach-engine/             SKILL.md + 4 references + research_packet.py
│   └── academic-research-assistant/      SKILL.md + 3 references + citations.py
├── README.md                             # this file
└── sales-page.md                         # buyer-facing bundle copy
```

## Install (buyers)
```
/plugin marketplace add gudi565/creator-skills-bundle
/plugin install creator-skills-toolkit@creator-skills-marketplace
```

## What's been tested
- **Cold Outreach Engine**: 13-scenario stress test, 0 critical / major bugs; the two refusals (no signal → research brief; push to fabricate → no) held every time.
- **Academic Research Assistant**: 4-scenario integrity test; 8 real sources verified one-by-one with **zero fabricated**; refused to invent citations and refused to ghostwrite when pushed.

Both skills' red-line behavior is the documented differentiator vs free skill libraries (the biggest of which self-rates quality D).

## Pricing / license
_To be set._ Suggested **$49–$99 one-time** for the bundle (vs $18–$58 bought separately). Bundle is the current market sweet spot per the 2026 research in this project's market-research.md.

## Compliance
Per Anthropic's Commercial Terms: don't brand as "Claude Code," don't proxy/resell Claude subscription credentials (users BYO API key), and assume policy can change without notice.

---

## More Claude skills by me

- [sql-helper](https://github.com/gudi565/sql-helper) — DBA-grade SQL discipline baked into every answer
- [commit-pr-cn](https://github.com/gudi565/commit-pr-cn) — Chinese-native commit messages & PR descriptions
- [claude-skills](https://github.com/gudi565/claude-skills) — full skill index

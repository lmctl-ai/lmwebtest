# AGENTS.md — lmwebtest

## Relationships

```repo-map
repo: lmctl-ai/lmwebtest
depends_on: lmctl-ai/lmcode, lmctl-ai/lmcode-js, lmctl-ai/lmctl, lmctl-ai/lmcurl, lmctl-ai/lmhtml, lmctl-ai/lmmock
publishes_to: npm:@lmctl-ai/lmwebtest # The release workflow publishes the lmwebtest CLI package.
tests: url:neochart.com, url:www.egtry.com
dependents: lmctlhq/lmeditor, lmctlhq/lmscript-io, lmctlhq/physics
```

Read durable-memory/index.md first: the ownership model, conventions, decisions and release notes (npm-release.md: how a version reaches npm). When you finish work another agent would need to know about, add a note in durable-memory/ and a line in the index in the same commit.

- Tests: `npm test` (Playwright; CI pins lmscript @lmctl-ai/lmctl@0.2.426 for the DSL test), `npm run check`.
- Web DSL: src/dsl/web.js and schema/lmwebtest.dsl.json change together; README "QA helpers" lists the QA methods.

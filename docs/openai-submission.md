# OpenAI plugin directory submission

The same skills ship to ChatGPT and Codex through `.codex-plugin/plugin.json`.
Its MCP config is `.codex-plugin/mcp.json`, not the root `.mcp.json`, because
OpenAI's portal rejects custom headers and needs an OAuth block that Claude does
not read. The hosted MCP server returns compact results by default, so the
OpenAI config needs no header.

## Build the package

From the repository root:

```sh
zip -qr guild-openai.zip . -x '.git/*' '.mcp.json' '.claude-plugin/marketplace.json' '.gitignore'
```

Bump `version` in both `.codex-plugin/plugin.json` and `.claude-plugin/plugin.json`
for each release. OpenAI rejects a reused version.

## Submit

1. In the OpenAI Platform, use an organization with business verification
   complete and a project with global data residency. The submitter needs the
   Apps Management Write role.
2. Upload `guild-openai.zip` in the plugin submission portal and resolve the
   automated findings.
3. Verify the domain. `https://api.guild.ai/.well-known/openai-apps-challenge`
   already serves the portal's token. Then run Rescan on the MCP server.
4. In Review details, enter the reviewer account. It must sign in without MFA,
   email codes or magic links. Never put credentials in this repository.
5. Run all eight test cases from `extensions.com.openai.review.test_cases`
   against that account in ChatGPT developer mode, correct `tools_triggered` to
   what actually ran, record the walkthrough, and set
   `review.demo_recording_url`.
6. Sign the policy attestations and submit.

OAuth uses Dynamic Client Registration at `https://api.guild.ai/v1/oauth/register`,
which accepts ChatGPT's HTTPS redirect URI, so no client ID or secret is needed.

References: [submission](https://developers.openai.com/plugins/deploy/submission),
[MCP review requirements](https://developers.openai.com/plugins/deploy/app-review),
[plugin guidelines](https://developers.openai.com/plugins/plugin-guidelines) and
[submission errors](https://developers.openai.com/plugins/deploy/submission-errors).

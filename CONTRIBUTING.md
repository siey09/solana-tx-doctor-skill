# Contributing

Contributions should make the skill more useful for real Solana builders.

## Good contributions

- new failure classes with realistic examples
- better transaction confirmation guidance
- safer wallet UX copy
- protocol-specific failure playbooks
- telemetry fields used in production
- evaluator prompts and expected outputs
- installer compatibility fixes

## Standards

- Keep `skill/SKILL.md` concise and route to focused files.
- Do not duplicate core Solana development guidance already handled by `solana-dev-skill`.
- Cite official or primary sources in `skill/resources.md` when adding new technical guidance.
- Never add executable binaries or opaque scripts.
- Never add examples containing private keys, seed phrases, or live API secrets.

## Pull request checklist

- [ ] Added or updated focused skill file only where needed
- [ ] Updated `skill/SKILL.md` routing if a new file was added
- [ ] Added a sample/evaluator prompt when relevant
- [ ] Ran `./scripts/validate.sh`
- [ ] No secrets included

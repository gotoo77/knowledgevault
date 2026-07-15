# Future MCP Integration

## Purpose

Allow agents to capture useful project knowledge at the moment it appears, without making the vault depend on agents or automated reasoning.

The goal is not to build an intelligent vault. The goal is to reduce capture friction while preserving human review.

## Architecture

```text
Agent / Codex / LLM
        ↓
      MCP
        ↓
Knowledge Vault Core
        ↓
Markdown files
```

The MCP is an adapter. It transports a structured intent from an agent.

Business rules belong to the core. The vault stores Markdown.

## Initial Policy

- create-only
- inbox-only
- vault-contained
- review-required
- idempotent

## Safety Boundary

Agent-provided content is untrusted input.

The core is responsible for validating:

- vault identity
- requested draft kind
- metadata shape
- filename generation
- idempotency key
- destination path
- path containment

The vault root must be configured outside the capture request. An agent may select a named configured vault, but must not provide an arbitrary filesystem destination.

The core must never trust an agent-provided absolute path or filename. The initial implementation must never follow an agent-controlled path outside the configured vault.

New files should be written atomically when the platform permits it.

## First Candidate Operation

```text
create_capture(request) -> created_note
```

The first core should not become a large abstraction. Its initial form can be a single tested function that validates a request and writes one new Markdown draft.

A minimal result could contain:

- `capture_id`
- `relative_path`
- `created`
- `duplicate`

Example:

```json
{
  "capture_id": "cap-01J...",
  "relative_path": "00 Inbox/Agent Captures/2026-07-15 - GOTUS - question - audio-desktop.md",
  "created": true,
  "duplicate": false
}
```

## Initial Destination

```text
00 Inbox/Agent Captures/
```

## Supported Draft Kinds

- `note`
- `question`
- `friction`
- `experiment`
- `observation`
- `decision-draft`

Use `decision-draft`, not `decision`, because accepting a decision requires explicit human validation.

## Explicit Non-Goals

- modifying existing notes
- deleting notes
- moving notes
- automatic classification outside Inbox
- committing or pushing
- accepting decisions
- semantic search
- graph restructuring

## Provenance

Captures should preserve, when available:

- producer
- session kind
- repository
- branch
- commit
- timestamp
- idempotency key

`capture_id` identifies the created capture. `idempotency_key` identifies the logical creation request and may be supplied by the caller to prevent duplicate captures after retries.

Example:

```yaml
source:
  producer: codex
  kind: agent-session
  derivation: generated-summary
  repository: gotoo77/gotus
  branch: main
  commit: abc1234
```

## Open Questions

- How is the default vault selected?
- Who generates `capture_id`?
- How are duplicate captures detected?
- Should templates live in the core or in the vault?
- What is the minimum provenance required?
- How are captures reviewed and promoted out of Inbox?
- Should provenance distinguish user-authored content, agent-generated text, summaries, and direct tool observations?
- Should callers provide an idempotency key while the core generates capture IDs?
- What minimal result should `create_capture` return?

## Implementation Trigger

Do not implement the MCP only because the architecture is attractive.

The implementation becomes justified when repeated dogfooding shows that an agent already has the context needed to capture useful knowledge, but the user must manually rewrite that knowledge into the vault.

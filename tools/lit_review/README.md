# LeanInfoTheory supervised review tooling

Start with [operations](../../docs/review-operations.md) and the
[canonical protocol](../../docs/review-protocol.md). Python validates/records local
workflow state; the actual implementation agent makes native reviewer calls.

- `cli.py`: explicit `inspect`, `instructions`, `api`, binding/session and phase
  entry points; no transport, scheduler, queue drain or next-step generator.
- `project.py`: LeanInfoTheory identities, owned `.lit-review/` records, exact
  plan contracts, chunk reviewer binding and supervised plan/step transitions.
- `project_source.py`: actual checkout/dependency facts and B/R/F working-byte capture.
- `library.py`: library rubric and existing-validator guidance embedded in requests.
- `core/`: inherited state, original-report/evidence contracts and guarded fixtures.
- `tests/`: isolated source-copy/adapter checks; not mathematical acceptance.

Canonical chunks run from C9 through C70. `C09` uses `C9` storage and preserves
the exact approved step spelling. PLAN and STEP requests include the
[post-release map](../../docs/plans/post-release-chunk-map.md) for C9--C24, the
[Release 3 map](../../docs/plans/release-3-chunk-map.md) for C25--C40, and the
[post-v0.3 map](../../docs/plans/post-v0.3-chunk-map.md) for C41--C70. The
exact chunk plan and criteria govern each review. For C41--C70 both delivery
modes include the map and the exact chunk plan, and admission rejects a
programme map submitted as the plan.
Prefixes: `lit-review:`, `lit-message:`, `lit-finding:`, `lit-auth:`.
Private records are durable, outside source capture/scratch cleanup. Production,
replay and fixture identities remain separate regardless of legacy operation labels.
See operations for actual-chunk-parent binding. Installation and chunk-range
extensions require separate authority from planning and review. The omitted
creation `transport` retains the installed
`multi_agent_v1` contract; `transport: "collaboration"` explicitly selects the
additional native format below. The adapter never guesses between identity fields.

## Collaboration transport

For a collaboration binding, retain the complete original creation result and the
actual `tool_call` (`name: "collaboration.spawn_agent"`, original `arguments`).
Arguments must record the requested `model: "gpt-6-astra"`,
`reasoning_effort: "ultra"`, `fork_turns: "none"`, `task_name`, and bootstrap
`message`. The unchanged canonical `requested` profile still expresses
`fork_context: false`; it is policy metadata, not a rewritten native argument.
Keep effective settings unknown unless the runtime reports them.

Record the actual `parent_task_id` and canonical `parent_role` separately. The
parent task must match `CODEX_THREAD_ID`; the original returned `task_name` must
equal both the reviewer handle and `parent_role + "/" + arguments.task_name`.
Do not synthesize an `agent_id`. Transport and original provenance are frozen in
the binding and session, with the existing parent/installer separation unchanged.

After durable dispatch intent, use `collaboration.followup_task` for the idle
persistent reviewer. Preserve its exact target, sent message, and entire result.
For PLAN or STEP, the message is either the inline request or the recorder's
[verified-file packet](../../docs/review-operations.md#verified-file-delivery-plan-and-step).
Choosing the latter needs no separate user approval. The reviewer still reads
the complete neutral request and confirms the exact bytes in its original report.
Empty immediate results must be recorded as `UNCERTAIN`, with no invented
submission ID. The existing original-report delivery confirmation can establish
delivery separately; it never constitutes report acceptance or closure.

This bounded transport accepts completed reports from an actual
`collaboration.list_agents` call. Preserve its full original JSON result and call
arguments. Exactly one entry must match the canonical reviewer `agent_name`, and
its `agent_status` must contain a nonempty `completed` string exactly equal to the
extracted original report. Running/progress states, duplicate matching entries,
wrong identities/tools, altered extraction, and stale request/source reports fail.
Direct `FINAL_ANSWER` messages can be retained as observations, but this adapter
does not convert them into invented list/wait results or accept them as this
transport's completion evidence. Observe the actual list result instead.

Both transports retain the same source, report-correlation, evidence, finding,
reconciliation and criterion-gap gates. Native provenance remains cooperatively
recorded, not authenticated. The narrow format support is not a live reviewer test.

## Bounded report-format recovery

An invalid report's later correction can conflict with its already confirmed
delivery bytes. `report_format_conflict_target` identifies an exact retained pair
and the only supported delta: removing one FAIL citation from one SATISFIED
criterion while preserving the FAIL record, verification and all other content.
`resolve_report_format_conflict` requires separate exact lead authority and adds
a resolution without rewriting either original classification or delivery.
Other conflicts and unclassified arrivals remain blocking.

`requalify_report_format_conflict` requires separate authority for the resolution
and supersedes the still-unaccepted request. It retains historical source and
readiness, then requires fresh initial validation, self-review, reassessment and
source-bound independent review. Neither operation supplies criterion success,
acceptance or closure. See operations for the exact sequence and limits; there
is no general conflict adjudicator or automatic retry.

## Checks and limits

Use `python -B tools/lit_review/cli.py api` for supported signatures. Test entry:
`python -B tools/lit_review/tests/run_tests.py`; run it only as authorized. Source-copy
tests may create synthetic commits in temporary repositories, never the real
checkout. Broaden inherited core regressions when shared behavior changes; maintained
test names do not make historical remediation stages a new installation programme.

Fixture guards/audit hooks are not OS isolation. Record commands, fingerprints,
outcomes and limits; report Windows symlink-privilege skips without changing machine
settings. Model-free sequences are not desktop queue tests; replays are not live
reviews or unattended readiness. Use `scripts/validate_release.py` for library
validation as documented. Before the first Release 3 public API addition, the
development validation route needs separate qualification against both releases.

The adapter reuses the shared core safeguards and unchanged criterion-gap policy,
not PFR live records, identities, manuscripts or historical archives. Provenance/
Apache-2.0 details are recorded in [PROVENANCE.md](PROVENANCE.md); preserve source notices.

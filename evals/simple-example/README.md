# simple-example

This scenario runs one shared evalset against two agentspecs.

The agents trim their input and put it in uppercase, so each case has one exact
expected output, scored with `equals_expected`. This checks the evaluation
pipeline; it does not measure data-analysis quality.

> `text-normalizer-no-codemode-demo` declares codemode off, and `text-normalizer-demo`
> declares no `codemode` setting. Check that codemode is on in the first agent
> before reading a difference between the two as the effect of codemode.

Canonical Evals docs: [https://datalayer.ai/docs/evals](https://datalayer.ai/docs/evals)

## Multi-Agentspec Variants

Use these agentspec ids:

- `text-normalizer-demo`: no `codemode` setting declared.
- `text-normalizer-no-codemode-demo`: codemode off.

## Files

- `simple-example.evalset.json`: canonical evalset spec for this scenario.

## How To Run In GitHub Actions

The repository workflow `.github/workflows/simple-example.yaml` runs this scenario with:

- `evalset-spec-file: evals/simple-example/simple-example.evalset.json`
- `agentspec-ids: text-normalizer-demo,text-normalizer-no-codemode-demo`

The run environment is `sdk`.

Execution target controls:

- `execution_target` defaults to `cloud` and can be set to `local`.
- `auto_start_local_agent_runtime` controls auto-start behavior for local runs.
- `local_agent_base_url` and `local_agent_name` configure local runtime endpoint/agent id.

With `execution_target: local`, name one agentspec per run: every agentspec is
registered under the same `local_agent_name`, and the first one is reused.

## Billing Entity UID

The workflow supports an optional billing context via repository secret:

- `DATALAYER_BILLING_ENTITY_UID`

In `.github/workflows/simple-example.yaml`, billing context is passed directly from the secret:

```yaml
billing-entity-uid: ${{ secrets.DATALAYER_BILLING_ENTITY_UID }}
```

This applies billing context to eval operations and optional runtime creation.

## Access Uploaded Reports

The workflow uploads the reports as one artifact.

From the GitHub UI:

1. Open the workflow run.
2. Open the `Artifacts` section.
3. Download `datalayer-evals-final-reports-sdk`.

Included report files:

- markdown report (`*.md`)
- csv report (`*.csv`)
- report log (`*.log`)
- optional timestamped markdown/csv outputs

From CLI (optional):

```bash
gh run download <run-id> --name datalayer-evals-final-reports-sdk --dir ./artifacts
```

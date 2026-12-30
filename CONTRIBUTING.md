# Contributing to ujumbe-parsers

Thank you for helping. The code of conduct, security policy and general contribution terms are the organisation defaults in [pesaclarity/.github](https://github.com/pesaclarity/.github). Please report security issues privately as described there, not in public issues.

## Setup

Install the Dart SDK 3.8 or newer, then:

```sh
dart pub get
```

## Checks run on your machine

The checks run locally and again on every pull request (`.github/workflows/check.yml` runs the same `tool/check`). Once per clone, turn on the git hook:

```sh
tool/setup-hooks
```

Then every `git push` first checks that the titles of the commits being pushed follow Conventional Commits, then runs the full `tool/check`: format, analyse, generated files, pack fixtures, `dart test` and the JSON Schema checks. Run `tool/check` by hand at any time, or `tool/check --fast` to skip the tests and schema checks while you work. The schema checks need [uv](https://docs.astral.sh/uv/) or `check-jsonschema` on your PATH; without them they are skipped with a notice. In an emergency, push with `git push --no-verify`, then fix and re-run `tool/check`.

## Parser packs

Adding or fixing an institution's pack is the most useful contribution. Follow "Adding an institution" in the [README](README.md).

- Synthetic data only. Never commit a real message, name, phone number, account number or receipt, even partly masked. The one exception: the owner may supply real messages to pin down a format; they keep their wording, spacing, amounts and dates, with every receipt, name, number and link replaced, and say so in the fixture file.
- Every rule needs at least one sample, and a pack is accepted only when all its samples pass.
- Bump the pack's `version` when its rules change, then run `dart run tool/bundle_packs.dart` so the packaged copy matches and `dart run tool/message_examples.dart` so [docs/MESSAGES.md](docs/MESSAGES.md) does (see "Regenerating generated files" in the [README](README.md#regenerating-generated-files)).

## Engine changes

- Amounts stay as integer minor units; no `double` anywhere money is handled.
- Raw message text must not outlive parsing, except for unmatched messages waiting in the review inbox.
- Add or update tests with every change.

## Commits and pull requests

- Small, focused pull requests against `dev`, with a short description of what changed and why. `main` takes only `dev` and release pull requests (see [docs/RELEASING.md](docs/RELEASING.md)).
- Every commit follows [Conventional Commits](https://www.conventionalcommits.org): `feat: add Equity Bank pack`, `fix: …`, `feat!: …` for a breaking change. Pull requests into `dev` are rebase-merged, so each commit lands on `dev` as is and the commits set the next version and the changelog (the pre-push hook checks each title).
- Changes users can see are `feat` or `fix`. Review follow-ups they don't see use a hidden type (`refactor`, `test`, `style`, `chore`, `docs`, `ci`, `build`) so the changelog stays clean. Write them as new commits: pushed history is never rewritten, and the hook rejects `fixup!`, `squash!` and `amend!` commits.
- One logical change per commit, one short title line.
- New dependencies need a reason in the pull request; the engine must stay free of Flutter.

## Releases

Maintainers cut releases and sign packs as described in [docs/RELEASING.md](docs/RELEASING.md). Contributors never need a signing key.

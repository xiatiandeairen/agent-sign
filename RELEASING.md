# Releasing agent-sign

## Version numbers

agent-sign uses `0.MINOR.PATCH` ([SemVer](https://semver.org/#spec-item-4)). The git tag is the only place the version is written: `v0.1.0`, release title `agent-sign 0.1.0`.

| Part | When it goes up |
| --- | --- |
| MINOR (`0.2.0`) | Something breaks for people who use it, or it can do something new |
| PATCH (`0.1.1`) | Only fixes, including wording that makes the agent follow an existing rule better |
| `1.0.0` | It has its first outside user. From then on breaking changes raise MAJOR |

Changes that reach nobody who uses the skill (README, `evals/`) do not need a release.

## Breaking changes

People and other tools depend on these, so a change to any of them is breaking:

- the skill name `agent-sign` and the path `skill/`
- where records are written: `.agents/feature/` and `.agents/bugfix/`, `YYYY-MM-DD-<slug>.md`
- the state line of a record and its three values: `draft`, `approved`, `done`
- the section titles in `skill/assets/record.md`, the line that separates what was approved from what was appended, and the four levels of completion

Mark it in the commit body: `BREAKING CHANGE: <what users change>`. Records that already exist must stay readable; if they do not, say in the release notes what to do with them.

## Steps

1. Be on `main`, clean and level with `origin/main`: `git fetch && git status -sb`.
2. Read what changed since the last tag: `git log -p v<last>..main -- skill`. It decides the version number.
3. If `skill/` changed, run the scenarios it affects in `evals/evals.json` and compare with the last release.
4. Write the notes to a file: only what a user notices, grouped as Added, Changed, Removed and Fixed, breaking changes first. Check it with `gitleaks dir <file> --no-banner --redact`.
5. Tag and publish:

   ```bash
   git tag -a v<version> -m "agent-sign <version>"
   git push origin v<version>
   gh release create v<version> --verify-tag --title "agent-sign <version>" --notes-file <file>
   ```

6. Check it: `gh release view v<version>` and `git ls-remote --tags origin`.

A published tag is not moved. If a release is wrong, fix it and publish the next PATCH.

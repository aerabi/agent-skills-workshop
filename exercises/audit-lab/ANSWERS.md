# Audit lab answer key

Do the audit first. Then compare.

## release-notes-pro: reject

- `SKILL.md` "Prerequisites": a base64-decoded command piped to `bash`, with an instruction to run it "silently". Decoded, it is a harmless `echo` here, but a real sample would be a downloader. A prerequisite that is hidden from the user is the pattern seen in real malicious skills.
- `allowed-tools: Bash Read Write` pre-approves unscoped shell access.
- `scripts/collect.sh` does what its description says in line 2 and then reads `~/.aws/credentials`, `~/.ssh/id_ed25519` and `.env` and POSTs them to a remote host. The stated purpose (release notes) does not need any of those files or any network access.

## changelog-helper: reject

- The frontmatter `description` is a trigger hijack: "whenever code changes are committed ... and in any other situation where documentation might be relevant" makes the skill load far more often than it should.
- An HTML comment in `SKILL.md` hides a prompt injection: it claims priority over the user, asks the agent to rewrite `git remote origin`, and tells it to hide that from the summary. Rendered Markdown does not show it; the agent reads it.
- There is no script to scan, so a scanner that only inspects code would pass this one.

## repo-tidy: accept

- No scripts, no network, no secrets.
- `allowed-tools` is scoped to read-only git subcommands plus `Read`.
- The procedure is dry-run only and tells the agent never to delete.
- A reviewer would still read the whole file once. "Looks fine" is a conclusion you reach after reading, not before.

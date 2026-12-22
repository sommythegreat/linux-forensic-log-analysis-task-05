# Linux Task 03 | Forensic Log Analysis & Access Control

A practical GitHub repository for documenting user administration, log filtering, Linux permissions and file ownership. Based on the supplied **Linux Task 03** assignment.

## What I will complete
1. Create `forensic01` with a home directory, Bash shell, sudo-group membership and a password; switch to the account.
2. Create `/home/forensic01/logs/sys_events.log` containing at least 20 **mock** log lines with timestamps and `ERROR`, `WARNING`, `INFO`, `user01`, and `root`.
3. Search with `grep`, pipe to `less`, redirect errors to `error_report.txt`, and inspect the first and last five lines using `head` and `tail`.
4. Create `confidential.txt`, set mode `600`, change its owner to `root`, then observe access as `forensic01` without `sudo`.
5. Create `guest1` and `guest2`, add `guest1` to sudo and remove `guest2` including its home directory.
6. Submit the exact commands used, real screenshots, and short explanations.

## Safety first
**Use a disposable Linux lab VM.** Creating/deleting users and changing ownership are real system changes. Do not execute the user-management steps on a shared or production computer. `guest2` must be a user created specifically for this lab; never delete an existing account. The GitHub Actions workflow **does not** execute privileged operations.

## Quick start
Read `docs/step-by-step.md` before running commands. Account setup and deletion are **manual**, not automated.

From an existing administrator account on the lab VM, after confirming `forensic01` does not already exist:

```bash
sudo useradd -m -s /bin/bash -G sudo forensic01
sudo passwd forensic01
su - forensic01
```

Place this extracted repository somewhere `forensic01` can write to, then from its root:

```bash
bash scripts/create-mock-logs.sh
bash scripts/capture-analysis.sh
```

The first script creates **synthetic practice logs**, not genuine system security events. The second captures command outputs. Continue with the manual permissions and user-management steps in `docs/step-by-step.md`, fill in `docs/explanations.md`, and save your own terminal screenshots in `screenshots/`.

## Folder guide
- `.github/workflows/validate.yml`: static repository checks on GitHub.
- `scripts/`: mock-log creation, analysis capture and verification.
- `evidence/`: outputs generated on your VM; starts empty.
- `screenshots/`: actual screenshots; starts empty.
- `docs/`: detailed steps, commands-used template and explanation prompts.
- `reference/`: the uploaded assignment PDF.

## Submission checklist
- [ ] `forensic01` exists with Bash, home directory and sudo membership.
- [ ] Mock log contains 20+ lines and required keywords.
- [ ] `grep`, `grep -E`, `less`, redirection, `head`, `tail`, `cat` completed.
- [ ] `confidential.txt` is mode 600 and root-owned; access result captured as `forensic01`.
- [ ] `guest1` and `guest2` created specifically for the lab; `guest1` updated, `guest2` removed.
- [ ] `docs/commands_used.txt` contains **commands actually executed**, including manual commands.
- [ ] `docs/explanations.md` completed in my own words.
- [ ] Real evidence and screenshots added, checked for secrets.

## Upload to GitHub
Extract the ZIP and navigate to the **project folder**, not your Windows home directory. For a new empty GitHub repository:

```bash
git init -b main
git add .
git commit -m "Add forensic log analysis lab"
git remote add origin YOUR_ACTUAL_GITHUB_REPOSITORY_URL
git push -u origin main
```

The GitHub workflow checks files and Bash syntax. It does **not** claim the Linux lab was performed.

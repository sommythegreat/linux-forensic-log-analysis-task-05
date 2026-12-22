# Task 03: step-by-step lab guide

## Part 1: User and log setup
1. On a **disposable lab VM**, inspect `id forensic01` and `getent passwd forensic01`. If the account does not exist, run `sudo useradd -m -s /bin/bash -G sudo forensic01` and `sudo passwd forensic01` using your existing administrator account. Never store the password.
2. Switch with `su - forensic01`, then check `whoami`, `pwd`, `id`.
3. Extract the repository into a location `forensic01` can write. Run `bash scripts/create-mock-logs.sh` once to create `/home/forensic01/logs/sys_events.log` with 22 synthetic timestamped events.

## Part 2: Log filtering
From `/home/forensic01/logs` run:

```bash
grep 'ERROR' sys_events.log
grep -E 'root|user01' sys_events.log
grep 'ERROR' sys_events.log | less
grep 'ERROR' sys_events.log > error_report.txt
head -n 5 sys_events.log
tail -n 5 sys_events.log
cat sys_events.log
```

Press `q` to exit `less`. Run `bash scripts/capture-analysis.sh` from the repository root to save actual outputs in `evidence/`. Keep real screenshots.

## Part 3: Permissions and ownership
As `forensic01`, from `/home/forensic01/logs`:

```bash
touch confidential.txt
chmod 600 confidential.txt
ls -l confidential.txt
sudo chown root:root confidential.txt
ls -l confidential.txt
cat confidential.txt
```

Record whether `cat` succeeds **without sudo** and any permission-denied message. Because the file is initially empty, an error or exit status is more informative than visible contents. Do not use `sudo cat` for the access test. Save a screenshot and your explanation.

## Part 4: Temporary user management
These commands **change the system**. On a disposable lab VM, check that `guest1` and `guest2` do not already exist, then run from an administrator account:

```bash
sudo useradd -m -s /bin/bash guest1
sudo useradd -m -s /bin/bash guest2
sudo usermod -aG sudo guest1
id guest1
sudo userdel -r guest2
getent passwd guest2
```

**Do not delete an existing guest2 account that you did not create for this exercise.** Record real results, including the absence of `guest2` after removal.

## Submission
- Update `docs/commands_used.txt` with the **exact commands you actually ran**, including any differences from this guide.
- Complete `docs/explanations.md` (2-3 lines each for `grep`, `chown`, `usermod`, plus the ownership observation).
- Add real screenshots to `screenshots/` and command outputs to `evidence/`.

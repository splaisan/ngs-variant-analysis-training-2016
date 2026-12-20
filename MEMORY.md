# MEMORY — ngs-variant-analysis-training-2016

## Now / Next

- Issue Pilot Work session runs on splaisan/ngs-variant-analysis-training-2016#2: another session does not continue it.
  Done 2026-12-19: PR #4 merged, branch deleted. The 3 SC1089 Findings are fixed (`vcf2index() {`).
  Check: `bash tests/test_botthom_findings.sh` prints 6 PASS lines.
  Steps after the merge: #3 (Bot'Thom Repo scan with no open HIGH or MEDIUM Code risks Finding).
- Issue Pilot Work session runs on splaisan/ngs-variant-analysis-training-2016#3: another session does not continue it.
  Branch `splaisan/3-bot-thom-rescan-the-repo-after-the-fix`, PR with `Closes #3`.
  The Done-when is met: Bot'Thom full Repo scan 4782 (trigger `new_commit`, 2026-12-19) of
  commit `b8d9257` shows CRITICAL 0, HIGH 0, MEDIUM 0, LOW 5, INFO 21. The 3 SC1089 Findings closed.
  Next: merge on the owner's yes. No steps after the merge.

## Facts

- Bot'Thom scans this Repo by itself when the head of `main` moves (trigger `new_commit`).
  The manual button: Repo page, "Scan now" at the bottom of the card with the Repo facts.
  Read-only check on pacbio01: `ssh r730` and `sqlite3 "file:/data/wt_data/botthom/db/botthom.db?mode=ro"`,
  table `repo_scans` (`repo_id` 98, `counts_json`) and table `findings` (`resolved_at is null` = open).
- Training material of 2016 (NGS variant analysis). The repo has no CI.
- `scripts/dot_myfunctions.txt` holds `function vcf2index {`, which is valid bash. Bot'Thom does not scan `.txt` files.

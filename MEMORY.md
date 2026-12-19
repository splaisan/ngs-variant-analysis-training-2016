# MEMORY — ngs-variant-analysis-training-2016

## Now / Next

- Issue Pilot Work session runs on splaisan/ngs-variant-analysis-training-2016#2: another session does not continue it.
  Branch `splaisan/2-bot-thom-code-risks-fix-3-real-findings`. The 3 SC1089 Findings are fixed:
  each `vcf2index {` header is now `vcf2index() {`. Check: `bash tests/test_botthom_findings.sh`
  prints 6 PASS lines. Next: pull request with `Closes #2`, then merge on the owner's yes.
  The Bot'Thom Repo scan after the merge needs a new issue.

## Facts

- Training material of 2016 (NGS variant analysis). The repo has no CI.
- `scripts/dot_myfunctions.txt` holds `function vcf2index {`, which is valid bash. Bot'Thom does not scan `.txt` files.

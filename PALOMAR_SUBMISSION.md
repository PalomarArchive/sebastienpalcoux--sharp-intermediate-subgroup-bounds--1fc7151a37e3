# Exact Palomar submission procedure

Prepared on 3 September 2026 for:

- GitHub owner: `sebastienpalcoux`
- intended public repository: `sebastienpalcoux/sharp-intermediate-subgroup-bounds`
- project layout: repository root
- Comparator configuration: `comparator.json`
- metadata: `formalization.yaml`

No separate Palomar account is created. Palomar uses a one-time GitHub
authorization to verify that the submitting GitHub account can push to the
public repository. Preserve the private status-page URL returned after
submission because it is the route back to the submission.

## A. Inspect the prepared snapshot

From the repository root:

```bash
python3 scripts/palomar_static_check.py
```

Expected ending:

```text
Palomar static packaging checks passed.
Challenge surface: 215 lines, 8035 bytes
Compared theorems: 9
```

For the complete local check, with Lean already installed:

```bash
lake update
bash scripts/check.sh
```

The Challenge file deliberately contains nine `sorry` placeholders. The
substantive files and `Solution.lean` do not. Five Solution declarations are
thin `Nat.card` adapters of unchanged manuscript-facing `Fintype.card`
theorems, introduced to make their exported statement telescopes independent
of local instances.

The exact Comparator/NanoDa reproduction can also be run locally with:

```bash
bash scripts/verify-comparator.sh
```

This extra command requires Git, Go, Rust, and network access and creates an
ignored `.cache/` directory. It is optional locally because GitHub Actions runs
it automatically before resubmission.

## B. Publish the snapshot on GitHub

### Recommended method: GitHub CLI

1. Install the GitHub CLI on Ubuntu when `gh` is not already available:

   ```bash
   sudo apt update
   sudo apt install gh
   ```

2. Authenticate in the browser under the GitHub account `sebastienpalcoux`:

   ```bash
   gh auth login --web --git-protocol https
   ```

   Choose `GitHub.com` when asked. Complete the browser authorization. Never
   paste a GitHub password, personal access token, recovery code, or SSH private
   key into ChatGPT.

3. In the unzipped project folder—the folder containing `Challenge.lean`,
   `lakefile.lean`, and `formalization.yaml`—run:

   ```bash
   git init -b main
   git config user.name "Sébastien Palcoux"
   git config user.email "sebastienpalcoux@gmail.com"
   git add .
   git status --short
   git commit -m "Initial Palomar submission snapshot"
   gh repo create sebastienpalcoux/sharp-intermediate-subgroup-bounds \
     --public --source=. --remote=origin --push
   ```

   The repository must be public. Do not commit `.lake/` or `lake-packages/`;
   the supplied `.gitignore` excludes them.

4. Record the immutable commit:

   ```bash
   git rev-parse HEAD
   ```

   Copy all 40 hexadecimal characters.

### Browser plus ordinary Git alternative

Create a new **public** repository at GitHub under `sebastienpalcoux` with the
name `sharp-intermediate-subgroup-bounds`. Leave the initialization boxes for a
README, `.gitignore`, and licence unchecked because those files are already in
this package. Then run in the project folder:

```bash
git init -b main
git config user.name "Sébastien Palcoux"
git config user.email "sebastienpalcoux@gmail.com"
git add .
git commit -m "Initial Palomar submission snapshot"
git remote add origin https://github.com/sebastienpalcoux/sharp-intermediate-subgroup-bounds.git
git push -u origin main
git rev-parse HEAD
```

GitHub no longer accepts an account password for command-line HTTPS pushes.
Use the GitHub CLI browser authentication above, an already configured SSH
key, or a GitHub personal access token stored through a credential manager.

## C. Check the published GitHub snapshot

On the repository page, confirm that the root visibly contains all of:

```text
Challenge.lean
Solution.lean
comparator.json
formalization.yaml
LICENSE
lean-toolchain
lakefile.lean
lake-manifest.json
```

Also confirm that `.github/workflows/lean.yml` is present and that the latest
**Lean, Comparator, and NanoDa checks** workflow is successful, including its
last Comparator/NanoDa step. Do not submit while that workflow is red or still
running. The browser's commit page can also copy the full commit SHA. Palomar
verifies that exact pushed commit; later changes to `main` are not included.

## D. Complete the Palomar form

Open:

<https://submit.palomar-registry.org/>

Enter:

- **Repository:** `sebastienpalcoux/sharp-intermediate-subgroup-bounds`
- **Commit:** the full 40-character SHA from `git rev-parse HEAD`
- **Project path:** leave blank, because the Lean project is at repository root
- **Comparator configuration path:** `comparator.json` (use the default when
  the form has already filled it)
- **Formalization metadata path:** `formalization.yaml` (use the default when
  already filled)
- **Existing Palomar ID / new version:** leave blank; this is a new result
- **Authorization relationship:** select the option saying that you are a
  responsible author or maintainer of the substantive formalization
- **Approval evidence:** leave blank; no separate third-party approval is
  needed for a repository you maintain
- **Private notes:** leave blank unless an operational note is genuinely useful;
  do not put sensitive information there

Review the registry preview carefully. It should display the project title and
the public description from `formalization.yaml`. Do not override preliminary
errors merely to force submission; fix the repository, commit a new snapshot,
push it, and use the new full SHA.

Select **Authenticate via GitHub and submit**. GitHub may ask for sign-in and
first-use authorization. Palomar uses this to confirm push access and does not
create a separate Palomar password/account.

## E. Preserve the submission state

After authentication, copy the complete status-page URL into a private note or
password manager. Palomar does not send an email and does not provide a normal
account dashboard. The status page shows:

1. the public mechanical-verification run;
2. the automated editorial review after mechanical verification succeeds; and
3. the final choice to register or withdraw when no blocking problem is found.

A `revision_required` outcome means editing the repository, making and pushing
a new commit, and starting a new submission with that new SHA. A review is tied
to the old immutable commit and cannot silently absorb later changes.

## F. Final registration decision

Read the complete automated review before choosing **Register**. Palomar's
mechanical stage checks the configured statement/proof correspondence and
allowed axioms and replays exported proofs, while its editorial stage checks
informal alignment and research interest. Neither stage is conventional human
peer review, a journal acceptance, a novelty guarantee, or an endorsement.

Registration is intended to be permanent and versioned. Once registered,
record the exact Palomar identifier and version, for example
`PALOMAR-YYYY-MM-DD-NNNNNN v1`, together with the registered entry URL.

Only after registration should the manuscript disclosure be revised. A precise
form will be prepared using the actual identifier, version, and wording of the
registered record; it should continue to say that no human mathematical review
has occurred unless that fact has changed.

## Licence decision

This prepared snapshot uses `Apache-2.0`, matching the Palomar starter
repository's conventional choice. Publishing the repository therefore makes
both the Lean sources and the included manuscript files available under that
licence. Change the licence and the matching `project.license` field before the
first public commit when those broad reuse and redistribution terms are not
intended. Palomar requires one unambiguous standard licence at repository root.

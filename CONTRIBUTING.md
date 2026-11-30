# Contributing

You can't push to `main` directly. Every change goes through a pull request (PR) that:

1. passes the automatic checks (the **CI** job builds all three programs and compares their output with `tests/expected/`), and
2. gets **one approving review** from another group member.

## One-time setup

1. Send the coordinator your GitHub username so they can add you as a collaborator. Accept the email invite.
2. Clone the repo and install the tools:

   ```bash
   git clone https://github.com/eustacewired/ics2401-assignment-1.git
   cd ics2401-assignment-1
   ./scripts/setup.sh
   ```

3. Make sure git knows who you are, so your commits are credited to you:

   ```bash
   git config --global user.name  "Your Name"
   git config --global user.email "the-email-on-your-github-account"
   ```

> Not a collaborator yet? You can still **fork** the repo, push to your fork, and open a PR from it. The steps are the same.

## Making a change

```bash
git switch main
git pull                                 # start from the latest main
git switch -c q2/handle-capitals         # new branch (naming below)

# ...edit, then test the task you touched:
./scripts/check.sh verbs                 # must say PASS

git add src/verbs.l
git commit -m "Q2: recognise capitalised verbs like 'Is'"
git push -u origin q2/handle-capitals
```

Then open the PR on GitHub (it shows a **Compare & pull request** button), fill in the template, and ask a teammate to review.

### Branch names

`<area>/<short-description>`, lowercase with dashes:

| Area | Use for |
|---|---|
| `q1i/` | `src/words.l` |
| `q1ii/` | `src/abc.l` |
| `q2/` | `src/verbs.l` |
| `docs/` | README, guides, the report |
| `scripts/` | anything in `scripts/` or `.github/` |

### Commit messages

Start with the task, then say what changed: `Q1(i): count digits as part of words`, `docs: add screenshots section`. Keep each commit to one idea.

## Code style

- **Comment heavily.** Every rule in a `.l` file gets a comment explaining what it matches and **why** it is in that position (Lex rule order matters). Follow the style already in `src/`.
- 4-space indentation, LF line endings (`.editorconfig` and `.gitattributes` handle this for you).
- Never commit `build/`, `results/`, `lex.yy.c` or compiled programs. They're git-ignored.

## Changing what the "correct" output is

`tests/expected/<task>.txt` is the agreed answer. If your change is *meant* to change the output (for example, you decide digits count as words), regenerate it:

```bash
./scripts/check.sh words                # build first; it will FAIL
./build/words tests/inputs/words.txt > tests/expected/words.txt
./scripts/check.sh words                # now PASS
```

Commit the new expected file **in the same PR** and explain the decision in the PR description, because it changes what the whole group submits.

## Reviewing a PR

- Pull the branch and run it: `gh pr checkout <number>`, then `./scripts/check.sh <task>`.
- Check that the comments still match the code.
- Approve, or leave comments saying what to change. Whoever opened the PR merges it after approval, using **Squash and merge**.

## Keeping your branch up to date

If GitHub says your branch is out of date or has conflicts:

```bash
git switch main && git pull
git switch your-branch
git merge main          # fix any conflicts, then:
git add . && git commit
git push
```

## Splitting the work (7 people)

Each question has its own owners (see the table in the README):

| Question | File | Owners | Branch prefix |
|---|---|---|---|
| Q1(i) | `src/words.l` | Eustace, Shemiramoth | `q1i/` |
| Q1(ii) | `src/abc.l` | Cecil, Samuel | `q1ii/` |
| Q2 | `src/verbs.l` | Kerry, Adrian, Mercy | `q2/` |

Owners write their question's code and review each other's PRs. For docs or script changes, ask anyone to review. To avoid two people editing the same lines at once, **open or claim an issue before starting** and assign yourself.

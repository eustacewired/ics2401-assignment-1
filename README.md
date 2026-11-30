# ICS 2401 Compiler Construction: Assignment I

Lex (flex) programs for Assignment I:

| Question | Task | Source | Run it |
|---|---|---|---|
| Q1(i) | Count the words in a file and their total size | [`src/words.l`](src/words.l) | `./scripts/q1i_words.sh` |
| Q1(ii) | Replace every occurrence of `abc` with `ABC` | [`src/abc.l`](src/abc.l) | `./scripts/q1ii_abc.sh` |
| Q2 | Recognise the 20 listed verbs | [`src/verbs.l`](src/verbs.l) | `./scripts/q2_verbs.sh` |

## Quick start

You need Linux or WSL (Ubuntu on Windows).

```bash
git clone https://github.com/eustacewired/ics2401-assignment-1.git
cd ics2401-assignment-1
./scripts/setup.sh          # installs flex and gcc (first time only)
./scripts/q1i_words.sh      # Q1(i)
./scripts/q1ii_abc.sh       # Q1(ii)
./scripts/q2_verbs.sh       # Q2
```

Each script builds its program, runs it on the sample input in `tests/inputs/`, and saves the input and output to `results/`. Pass a file name to use your own input, or `-` to type input live. [docs/HOW_TO_RUN.md](docs/HOW_TO_RUN.md) has the full guide, the manual commands for screenshots, and the design decisions to mention in the write-up.

## Repository layout

```
src/                 Lex source, one file per question
scripts/
  setup.sh           install flex + gcc
  q1i_words.sh       build + run Q1(i)
  q1ii_abc.sh        build + run Q1(ii)
  q2_verbs.sh        build + run Q2
  check.sh           compare a task's output with tests/expected/
tests/
  inputs/            sample input for each task
  expected/          the correct output for each sample input
docs/                how-to-run guide and write-up notes
.github/             CI, pull request and issue templates
build/, results/     created when you run a script (git-ignored)
```

## Group members

This was group work for 7 people, split by question. Owners write their question's code and review each other's pull requests. Eustace also coordinates: merging pull requests, looking after the repo and handing in the final submission.

| # | Name | Reg. No. | GitHub | Question |
|---|---|---|---|---|
| 1 | Eustace | | [@eustacewired](https://github.com/eustacewired) | Q1(i) word count, plus coordinator |
| 2 | Shemiramoth Mugo | | [@Shemira01](https://github.com/Shemira01) | Q1(i) word count |
| 3 | Cecil Kioko | | [@anotherrealm](https://github.com/anotherrealm) | Q1(ii) abc → ABC |
| 4 | Samuel Kuria | | [@samkuria](https://github.com/samkuria) | Q1(ii) abc → ABC |
| 5 | Kerry Nkiria | | [@kerrynkiria](https://github.com/kerrynkiria) | Q2 verbs |
| 6 | Adrian | | [@ADRIAN-gif-dev](https://github.com/ADRIAN-gif-dev) | Q2 verbs |
| 7 | Mercy Nzambi | | [@Mercy-Nzambi](https://github.com/Mercy-Nzambi) | Q2 verbs |

Fill in your registration number (and full name, if it's missing) in your first pull request.

## Contributing

`main` is protected. Every change goes through a pull request that passes the automatic checks and gets one approval. See [CONTRIBUTING.md](CONTRIBUTING.md) for the steps.

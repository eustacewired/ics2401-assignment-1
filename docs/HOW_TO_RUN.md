# ICS 2401 Assignment I: How to run it

The repository layout is described in the [README](../README.md). All commands below are run from the **repo root** (the folder you cloned).

## Step 1: Open Ubuntu and go to the repo

```bash
cd ~/assignment1          # or wherever you cloned it
```

## Step 2: Install the tools (first time only)

```bash
./scripts/setup.sh
```

## Step 3: Run one question at a time

```bash
./scripts/q1i_words.sh      # Q1(i)
./scripts/q1ii_abc.sh       # Q1(ii)
./scripts/q2_verbs.sh       # Q2
```

Each script runs `flex`, then `gcc`, then the program on the sample input. It prints the input and output and saves them to `results/<name>.txt`.

Other ways to run each script:

```bash
./scripts/q2_verbs.sh myfile.txt   # use your own input file
./scripts/q2_verbs.sh -            # type input live, then Enter and Ctrl+D
```

### Expected output on the sample inputs

- **Q1(i):** `Words: 6` and `Total size: 28 characters`
- **Q1(ii):** `ABC is easy as ABCd.` and `The fABCab and Abc stay?`
- **Q2:** `is`, `being`, `been`, `was`, `were`, `will`, `go`, `can`, `do`, `has` and `had` are verbs. `island`, `going` and `gone` are **not**.

## Doing it by hand (for screenshots)

The scripts just run these commands. To show each step yourself:

```bash
cat src/words.l                 # show the code
flex src/words.l                # Lex -> C  (creates lex.yy.c)
gcc lex.yy.c -o words           # C -> program
cat tests/inputs/words.txt      # show the input
./words tests/inputs/words.txt  # run it
```

For the other two questions, swap in `src/abc.l` / `abc` / `tests/inputs/abc.txt` and `src/verbs.l` / `verbs` / `tests/inputs/verbs.txt`. These files are git-ignored, so they won't be committed by accident.

## If something goes wrong

| Error | Fix |
|---|---|
| `flex/gcc not found` | Run `./scripts/setup.sh` |
| `Permission denied` running a script | `chmod +x scripts/*.sh` |
| `$'\r': command not found` | A file was saved with Windows line endings: `sed -i 's/\r$//' scripts/*.sh src/*.l tests/*/*.txt` |
| The program waits and prints nothing | It's reading the keyboard. Type text and press Ctrl+D, or pass a file name |

## Decisions written into the code (mention these in your submission)

- **Q1(i):** a "word" is a run of letters (`[a-zA-Z]+`). Numbers and punctuation are not words. "Total size" is the total number of letters across all words.
- **Q1(ii):** every occurrence of `abc` is replaced, including inside longer words (`fabcab` becomes `fABCab`), as the question asks. Matching is case-sensitive, so `Abc` stays the same.
- **Q2:** the verb rule comes **before** the general word rule. Lex picks the **longest** match, and on a tie it picks the **first** rule. So `is` is a verb (tie, and the verb rule is first), while `island` is not (the word rule matches more letters).

## Viewing the files from Windows

In File Explorer, open `\\wsl$\Ubuntu\home\<your-user>\`, or run `explorer.exe .` from inside the folder.

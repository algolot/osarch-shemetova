# Lab 8 — Bandit 0–12, and my first bash script
Shemetova · Date: 2026-12-15

## Levels

| Level | Command(s) | Reasoning |
| :--- | :--- | :--- |
| `0 → 1` | `ls -la && cat readme` | Lists the home directory and prints the plain-text `readme` file containing the next password. |
| `1 → 2` | `cat ./-` | Uses a relative path `./-` so `cat` reads the dash-named file instead of treating `-` as standard input. |
| `2 → 3` | `cat "./--spaces in this filename--"` | Quotes the filename and prefixes `./` so the shell passes spaces and leading dashes as a single file path. |
| `3 → 4` | `ls -la inhere && cat inhere/...Hiding-From-You` | Uses `-a` to reveal hidden dotfiles inside `inhere` and prints the hidden file's contents. |
| `4 → 5` | `file inhere/* && cat inhere/-file07` | Inspects file types across `inhere` to locate the only human-readable ASCII text file before reading it. |
| `5 → 6` | `find inhere -type f -size 1033c ! -executable -exec cat {} +` | Searches `inhere` by exact byte size (`1033c`), regular-file type, and non-executable permissions to isolate the target file. |
| `6 → 7` | `find / -user bandit7 -group bandit6 -size 33c 2>/dev/null` | Searches the filesystem for a 33-byte file owned by `bandit7` and group `bandit6` while discarding permission errors. |
| `7 → 8` | `grep -w "millionth" data.txt` | Filters `data.txt` for the exact word `millionth` to retrieve the password next to it. |
| `8 → 9` | `sort data.txt | uniq -u` | Sorts `data.txt` so duplicate lines are adjacent and uses `uniq -u` to print the single line occurring once. |
| `9 → 10` | `strings data.txt | grep -E '={3,}'` | Extracts printable strings from binary data and filters for human-readable text preceded by multiple `=` characters. |
| `10 → 11` | `base64 -d data.txt` | Decodes the Base64-encoded contents of `data.txt` back into plain ASCII text. |
| `11 → 12` | `tr 'A-Za-z' 'N-ZA-Mn-za-m' < data.txt` | Reverses the ROT13 substitution cipher by shifting uppercase and lowercase letters by 13 positions. |
| `12 → 13` | `mktemp -d`, `xxd -r`, `file`, `gzip -d`, `bzip2 -d`, `tar -xf` | Reconstructs binary bytes from a hexdump inside an isolated `/tmp` directory and iteratively decompresses nested `gzip`, `bzip2`, and `tar` layers until reaching ASCII text. |

## The script

`scripts/bandit.sh` is an SSH helper script that connects to a chosen OverTheWire Bandit level without storing credentials. It is invoked from the terminal as `./scripts/bandit.sh <level>` (for example, `./scripts/bandit.sh 5`).

The script enforces three validation checks before running `ssh`:
1. **Argument count (`$# -ne 1`):** Ensures exactly one argument is passed and prints a usage message to `stderr` (`>&2`) with exit code `1` otherwise.
2. **Numeric format (`[[ ! "$1" =~ ^[0-9]+$ ]]`):** Confirms the argument contains only digits (at least one), preventing malformed usernames or injected SSH flags.
3. **Level range (`0`–`12`):** Rejects numbers outside the levels completed in this lab before initiating a network connection.

This script replaces typing the full `ssh bandit<N>@bandit.labs.overthewire.org -p 2220` connection command manually at the start of every level from `0` through `12`.

## What did not work the first time

- Initially I didn't open the website with instructions so I had no idea what to do and what to search
- During Level `12 → 13`, after unpacking `data5.bin` with `tar -xf data5.bin`, I ran `mv data5.bin data5.bz2 && bzip2 -d data5.bz2` and got `bzip2: data5.bz2 is not a bzip2 file.` The error happened because `data5.bin` was the already-extracted `tar` archive, whereas `bzip2` compression belonged to the newly unpacked `data6.bin` file. Running `ls -la` after every `tar -xf` and verifying the new filename with `file` resolved the issue.

## Evidence
- [evidence/script-run-level-5.txt](evidence/script-run-level-5.txt) — the script connecting as bandit5
- [evidence/script-run-no-argument.txt](evidence/script-run-no-argument.txt) — the refusal and its exit code
- [evidence/shellcheck-clean.txt](evidence/shellcheck-clean.txt) — ShellCheck with no findings

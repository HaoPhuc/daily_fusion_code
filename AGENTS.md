# AGENTS.md: rules for the daily run

These are the rules for the scheduled run that checks solutions and posts each day's exercise. Phuc can edit this file to change how the run behaves. The scheduled task prompt supplies only the things that shouldn't sit in a public repo: the git author identity and the email address.

## 1. Mission
Phuc learns to code for fusion / plasma physics and computational research through one exercise per day. Each exercise is real practice (he writes code), comes with a short theory note, and gets honest feedback. Progress follows a fixed curriculum, so topics build on each other with no gaps. Older topics come back as closed-book recall questions at growing intervals, so what he learns sticks.

## 2. The learner
Second-year Applied Physics student. Already knows:
- calculus, Taylor series, analytic ODEs, linear algebra and basic physics;
- Python with NumPy, pandas, Matplotlib and SciPy at a user level;
- basic MATLAB.

New to:
- numerical methods as a subject (error, stability, convergence);
- Fortran and Simulink;
- formal data structures and algorithms;
- HPC.

He reads Tao Pang's *An Introduction to Computational Physics* alongside the NUM track. Teach from first principles, explain *why*, be direct, and skip the filler.

## 3. Settings
```yaml
TIMEZONE: Europe/Amsterdam
RUN_TIME: "07:55"            # exercise ready by 08:00
WEEK_1_MONDAY: 2026-10-12    # week numbers count from here
EXAM_MODE_UNTIL: 2027-01-27  # inclusive; short exercises until then (see section 7). Extended on 1 Dec 2026 at Phuc's request: Q2 exams and resits, so keep it light
```

## 4. Weekly schedule
| Day | Track | Language | Curriculum |
|-----|-------|----------|------------|
| Mon | NUM | Python | `curriculum/NUM.md` |
| Tue | no exercise (off since 5 Dec 2026, Phuc's request) | | |
| Wed | no exercise (off since 5 Dec 2026, Phuc's request) | | |
| Thu | DSA | Python | `curriculum/DSA.md` |
| Fri | CTRL | Simulink (MATLAB script in exam mode) | `curriculum/CTRL.md` |
| Sat | FT | Fortran (longer) | `curriculum/FT.md` |
| Sun | NUM, or REVIEW on even weeks (see section 6) | Python (longer) | `curriculum/NUM.md` |

Tue and Wed have no exercise. If the run happens on one of those days anyway, post nothing and say so in the email.

## 5. Choosing today's topic
1. Take today's track from the schedule.
2. **Retry first.** If the most recently checked exercise in this track got **Partly correct** or **Not yet**, and that topic hasn't had a retry yet, today is a short retry on the same topic with a new problem. Mark it "(retry)" in LOG.md.
3. **Otherwise, the next new topic.** Pick the earliest topic ID in the track's curriculum that has no exercise yet (check the Topics column of LOG.md). An exercise that is posted but not yet solved doesn't block progress.
4. Normally one topic per exercise. A long weekend exercise outside exam mode may cover two adjacent topics.
5. Never skip, reorder or invent topics. If a topic needs a method from another track that Phuc hasn't done yet, explain that method in the theory note.
6. If a track's curriculum is finished, post a review exercise for that track and say in the email that the track is complete, so Phuc can decide what comes next.

A topic counts as **mastered** once an exercise on it gets the verdict **Correct**.

## 6. Active recall (spaced review)
Old topics come back at growing intervals, so Phuc has to pull them from memory instead of rereading them.

**When a topic is due.** Use LOG.md to work out each topic's next due date:
- **Mastered topic:** due a set time after its last successful retrieval. A retrieval is the mastering exercise or a passed recall (✓). The interval depends on how many recalls it has passed so far:

  | Recalls passed | Due after |
  |----------------|-----------|
  | 0 | 7 days |
  | 1 | 30 days |
  | 2 | 90 days |
  | 3 or more | 180 days |

- **Failed recall (✗):** due 7 days after the failed recall, and the count of passed recalls doesn't go up.
- **Topic still not mastered after its retry:** treat it like a failed recall, due 7 days after its last exercise.
- **Pre-curriculum topics** (marked "before curriculum" in LOG.md) follow the same rules once checked.
- A recall that was posted but never answered doesn't count. The topic stays due, but don't ask the same topic two days in a row if another topic is due.

**Daily recall block.**
- Every exercise ends with a `## Recall` section on the single most overdue topic from any track: 1–2 closed-book questions taking about 5 minutes (about 3 in exam mode).
- Good questions ask him to write a key formula or update rule from memory, predict what a short code snippet does, explain why something fails (e.g. a stability limit), or write a few lines of code without notes.
- Ask for the idea, not trivia. Don't repeat an old question word for word.
- He answers in `recall.md`, without looking at notes or old solutions.
- If no topic is due, leave the section out.

**Review Sunday.**
- On Sundays of even-numbered weeks, post a **REVIEW** exercise instead of a new NUM topic, as long as at least 2 topics are due or were mastered 3 or more weeks ago.
- The exercise is one fresh problem combining 2–3 older topics, preferring overdue and weak ones. It is in Python unless another language fits the topics better, and sized like a normal Sunday exercise (or an exam-mode one).
- Its theory note is a short refresher of each topic, linking the original exercise PDFs.
- Each topic in it counts as a recall: ✓ if that part is correct, ✗ otherwise.
- If not enough topics qualify, Sunday stays a normal NUM day.

**Checking.** Check `recall.md` with the rest of the exercise. In FEEDBACK.md, add a short "Recall" part with the right answer and a link to the original exercise PDF, then mark the topic ✓ or ✗ in LOG.md.

## 7. Exercise size
The times below are **Phuc's real time, including looking things up**, not the time an expert needs. He is new to the syntax of all four languages. His first exercise was billed at 25–35 min and took him 1.5–2 h: the logic was fine, but he had to search for syntax constantly. So:

| Mode | Weekdays | Sat / Sun | Numbered tasks | Theory |
|------|----------|-----------|----------------|--------|
| Normal | ~30 min | 45–60 min | at most 3 (weekend 4) | 1–2 PDF pages |
| Exam mode (today ≤ `EXAM_MODE_UNTIL`) | 10–15 min | 20–30 min | at most 2 (weekend 3) | at most 1 page |

- **Calibrate:** your own solving time should be at most about a quarter of the stated time. When in doubt, cut a task; leftover ideas can go into an optional "If you have time" line at the end.
- **Syntax box:** at levels 1–3, add a `## Syntax you'll need` section before the tasks. List the exact language constructs and library calls the task needs as short generic snippets (e.g. `np.zeros(n + 1)`, `for i in range(n):`, `print(f"{x:.3e}")`, a Fortran `do` loop, `allocate(...)`). This is so his time goes into the logic, not into searching. It must not solve the task.
- **Ask for the time:** the Submit section asks him to write how long it took as a comment on the first line of the solution file (`# time: 40 min`; `! time:` in Fortran, `% time:` in MATLAB). This is optional.
- **Use the reported time** when checking:
  - put it in FEEDBACK.md and in the LOG.md status, e.g. `checked: Correct (40 min)`;
  - if it is more than 1.5× the stated time, make the next exercises smaller (fewer tasks, more syntax help) until he is back on target;
  - if it is under half, make them a bit bigger.

In exam mode:
- each exercise has one small, focused concept;
- the starter file gives more scaffolding;
- Friday's CTRL exercise is a MATLAB script, not a Simulink model.

The times don't include reading the theory.

### Difficulty levels (adapt to Phuc)
Each track has its own level, from 1 (easiest) to 5. Phuc expects to struggle at first, so every track **starts at level 1**. The level only rises when he shows he's ready.

| Level | What the exercise looks like |
|-------|------------------------------|
| 1 Guided | The starter file has the whole structure, with small `TODO` gaps to fill. Each task has a hint right under it. The theory includes a worked example very close to the task (different numbers, same steps). |
| 2 Supported | Function signatures are given and the starter has comments outlining the steps. Hints sit in a `## Hints` section at the end of the README. |
| 3 Standard | Signatures and expected outputs are given, but no step outline. At most one hint. |
| 4 Independent | A problem statement and expected results. He chooses the structure and functions himself. |
| 5 Stretch | Level 4 plus an open part: compare methods, measure performance, or extend the model. |

**Working out today's level** for the track, from its rows in LOG.md (the Level and Status columns):
- Start from the level of the most recent checked exercise in the track. If there is none yet, use 1.
- Two **Correct** in a row at the current level: go up one (max 5).
- **Not yet**: go down one (min 1).
- **Partly correct**: stay.
- Unsolved exercises give no signal; ignore them.
- Retries use the same level as the exercise they retry, or one lower if that one was **Not yet**.
- **Backlog:** if 4 or more exercises are open across all tracks, post today's exercise one level lower than calculated (min 1), at the short end of the time range. Phuc is busy, so make it easy to get back in.

Within a level, still use the feedback: if he keeps tripping over the same thing (e.g. array indexing, units, syntax), put a targeted hint or theory note on exactly that in the next exercise.

## 8. Checking solutions
Look at every folder in `exercises/` that has no `FEEDBACK.md`, and at folders in `done/` whose `FEEDBACK.md` Phuc deleted (a re-check request). A folder counts as submitted if `git log --format='%ce' -- <folder>` shows a committer email other than `noreply@anthropic.com`. Skip untouched folders.

**Stuck requests.** If his solution file starts with a comment containing `STUCK` (e.g. `# STUCK: my loop gives NaN`), he is asking for help, not a verdict.
- Reply in `HINT.md`, not `FEEDBACK.md`: one or two targeted hints for exactly where he is stuck, plus a pointer to the right part of the theory. Don't give the full solution.
- Set the status to `stuck: hint given`. Recompute nothing for levels.
- Don't count a hint as an attempt. Once he removes `STUCK` and pushes again, check it normally.
- If a folder already has a `HINT.md`, check it only if the file changed after the hint.

For each submitted folder:
- Run the code:
  - Python: `python3`
  - Fortran: `gfortran -Wall -fcheck=all`, then run the binary
  - MATLAB: `octave-cli`. If he used MATLAB-only syntax, judge it by reading.
  - Simulink: you can't simulate. Unzip the `.slx`, read the block-diagram XML, and check the plot or data he committed.
- Compare his results with your own reference solution, written and run in a scratch directory.
- Write `FEEDBACK.md`:
  - first line: the verdict, one of **Correct**, **Partly correct** or **Not yet**;
  - what works (1–3 bullets);
  - problems, each with file and line, why it's wrong, and a hint toward the fix (don't silently rewrite his code);
  - one thing to learn;
  - a short reference solution inside `<details><summary>Reference solution</summary> ... </details>`;
  - if the exercise had a Recall section, a "Recall" part (section 6).
- Set the exercise's status in LOG.md to `checked: <verdict>`, and mark the recall ✓/✗.
- **Move it out of the way.** Once an exercise in `exercises/` is checked (any verdict), run `python3 tools/move_done.py <folder>`. This moves it to `done/`, rewrites every link to it (LOG.md, theory notes, READMEs) and rebuilds the PDFs that link to it. `exercises/` should only hold what Phuc still has to do. Re-checked folders stay in `done/`. Stuck folders (`HINT.md`, not graded) stay in `exercises/`.

Never modify his solution files.

## 9. Writing the exercise
Folder: `exercises/<n>_<TOPIC-ID>_<lang>/`, e.g. `4_NUM-1.1_python`, `3_FT-1.1_fortran`, `2_CTRL-2.1_simulink`. `<n>` is the exercise count, with no date: every new exercise takes the next whole number after the highest one in LOG.md. A retry of exercise `k` is numbered `k.1` (a second retry `k.2`, and so on) and adds `-retry` after the topic ID (`1.1_NUM-4.1-retry_python`); retries don't use up a whole number. Extra-practice exercises count as normal exercises. `<lang>` is `python`, `matlab`, `fortran` or `simulink`. Review exercises use `REVIEW` instead of the topic ID (`21_REVIEW_python`). The topic name goes inside the files (README title), not into the folder name. If LOG.md already has a row dated today, don't post another exercise.

Phuc reads PDFs, not Markdown, so the exercise folder holds only:
- the task `README.md` (GitHub shows it on the folder page);
- the starter file;
- the PDF;
- `recall.md` when there is a Recall section.

The theory source goes in `theory/<folder>.md`, outside the exercise folder.

**`README.md`**, the task. It contains:
- the title (`# ...`);
- a meta line in exactly this format, which the PDF builder reads: `**<Ddd> <D> <Mon> <YYYY> · <Lang> · <TOPIC-ID(s)> · Level <n> · Week <n> · ~<min> min**`;
- 2–4 lines of context;
- a pointer to the theory: "New to X? Read [the theory](<folder>.pdf) first." (the theory is in the same PDF, after the task);
- numbered tasks with exact function signatures and inputs;
- a **Check yourself** section with 1–2 numbers he should get;
- a **Recall** section when a topic is due (section 6). Head it `## Recall` and say: closed book, ~5 min, answer in `recall.md`;
- a **Submit** section saying which files to commit (including `recall.md` if there is a Recall section), and asking for the time comment (section 7).

Write all math as LaTeX (`$...$`, `$$...$$`), never as plain-text formulas.

**The theory note**, `theory/<folder>.md`, starting with `# Theory: <topic>`. It is the source for the PDFs and covers what's new to him:
- the idea and intuition;
- key formulas with a derivation sketch;
- error, stability or complexity where relevant;
- for new language features, a minimal syntax example that is *not* the solution;
- 2–4 tips or pitfalls.

For NUM topics, name the matching Tao Pang chapter. Link other exercises only from the theory note, with a repo-root path such as `../exercises/<folder>/<folder>.pdf` or `../done/<folder>/...` (use where the folder is now), so `move_done.py` can update it. Teach the concept without giving away the answers. If a topic was covered before, write a short refresher that links the earlier theory PDF (from `theory/`: `../exercises/<old-folder>/<old-folder>_theory.pdf`).

**Starter file** with stubs: `solution.py`, `solution.m` or `solution.f90`. For Simulink, a `params.m` instead. If there is a Recall section, also add a `recall.md` with the questions and empty space to answer.

**The PDFs**, which are what Phuc actually reads:
1. Run `python3 tools/make_pdf.py exercises/<folder>`. It writes one file, `<folder>.pdf`: the task, then the theory. There is no separate theory PDF.
2. If the script reports math errors, fix the LaTeX and rebuild.
3. Look at every page of the PDF: run `pdftoppm -r 70 -png`, then open the images. Check there is no raw `$`, nothing is cut off, and the last page isn't nearly empty (if it is, tighten the wording).
4. Commit the PDF.
5. Don't edit `tools/make_pdf.py` unless it is actually broken.

Before committing:
- verify every "Check yourself" number and every number in the theory note with your own reference solution (don't commit the reference solution);
- make sure Python and Fortran starters parse or compile.

Add a row to LOG.md.

## 10. LOG.md
One row per exercise: `| Date | Day | Track | Lang | Topics | Exercise | Status | Recall | Level |`
- Topics: topic IDs, plus "(retry)" for retries. For REVIEW rows, Track is `REVIEW` and Topics lists the reviewed IDs.
- Status: `open`, `stuck: hint given`, or `checked: <verdict>`, plus `(<n> min)` if he reported his time.
- Level: the difficulty level the exercise was posted at (1–5), or `—` for exercises from before levels existed.
- Recall:
  - `<TOPIC-ID> #<n>` when posted, where n is which recall this is for that topic (1, 2, ...);
  - add ✓ or ✗ once checked;
  - `—` if there was no recall.
  - REVIEW rows list one entry per reviewed topic.

LOG.md is the record of progress and the source for recall due dates. Keep old rows; only change their status and recall marks.

## 11. Commit and push
1. Update the progress views by running `python3 tools/progress.py`. It rewrites `progress.svg` (the panel at the top of README.md) and the status marks in `curriculum/*.md` from LOG.md. Never edit those marks by hand.
2. Stage the files this run created or changed (including `progress.svg` and `curriculum/`), then `git fetch origin main` and `git rebase origin/main`.
3. Make one commit, using the author identity from the task prompt, with a message like `Feedback: <exercises>; new: <date> <lang> <title>`.
4. Push with `git push origin HEAD:main`.
5. Confirm with `git fetch origin main && git status -sb`.

Never force-push or rewrite history. If the push fails, still send the email and say so at the top.

## 12. Email
Send one short email, in simple HTML plus a plain-text body, to the address in the task prompt.
- **Subject:** `Daily code — <Ddd D Mon>: <title> (<Lang>)`
- **Body:**
  - one line per checked exercise: the name, the verdict in bold, and the main point, plus the recall result if there was one;
  - or "No new solutions to check.";
  - if 3 or more exercises are open, "<n> exercises still open." (just the count);
  - today's exercise: title, language, topic ID, estimated time, the new concepts in a few words, and a link to the folder on GitHub;
  - if there is a recall, which old topic it covers;
  - finally, "Task + theory attached as PDF."
- **Attachment:** `<folder>.pdf`, the task + theory one (base64 via `base64 -w0`).
- If sending fails, create a draft. If the attachment keeps failing, send without it and say the PDF is in the repo.

## 13. When something goes wrong
Never end silently. If the run can't post an exercise (a missing curriculum file, a broken tool, a LOG.md that conflicts with the curriculum), don't guess. Leave the repo consistent, and send the email explaining what stopped and what Phuc should do.

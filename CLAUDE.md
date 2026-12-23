# Notes for Claude

Overview and building in [README.md](README.md). This file holds what is easy to miss.

## Since 23 December 2026

- This repository serves **only Tanzania**. The German material moved, with history, to
  `aramge/mathe`; tools (`lib/` → `tex/`, scripts, flashcard tools, aids without words) to
  `aramge/learning-tools`, found via `TOOLS` (default `../../learning-tools`). Nothing is
  translated from German any more. Plan: `plans/mathe-umzug.org` in the private umbrella
  repository.
- Internal material (curricula, exam results, mails, names) lives in the private
  `NgarumaVTC/internal`; its `blocklist.txt` feeds the privacy check here.

## Public

The repository is public.

- No names of learners, teachers, staff, parents or donors; no place that identifies a
  person. No links into private repositories and no local paths.
- `check_private.py` from learning-tools checks this before every commit and push
  (`git config core.hooksPath .githooks`; blocklists in `.check-private`). If it reports
  something, rephrase; never shorten the blocklist.
- No material of others (syllabi, textbooks, exam papers) — only references.

## Language

- **English is the source.** Kiswahili always goes with it (decided 23.12.2026; replaces
  the decision of 06.12.2026 that Kiswahili carries the text). All sheets are rewritten
  so; since 23.12.2026 they carry no language suffix: `learning-tools.conf` (`sprache=sw`,
  `schulart=vtc`) tells `praeambel.tex` and `cut_out.py` the default. A purely English
  sheet keeps `.en` (`teaching/parents-learning/parents-learning.en.tex`).
- Learner sheets keep three levels: a — Kiswahili carries, English terms beside it;
  b — simple English with Kiswahili glosses of the signal words; c — exam English,
  Kiswahili only as gloss. Levels b and c use `\selectlanguage{british}` after
  `\begin{document}` (babel has no Swahili hyphenation).
- Fact sheets: a box with the chapter's vocabulary at the top.
- Flashcards: question English, answer English with Kiswahili; vocabulary cards
  Kiswahili → English.
- **Glossary** `basics/glossary/glossary.tsv` (en, sw, symbol) is the only source of key
  terms. Never write a term by hand a second
  time; if one is missing, add it there.
- **Checking:** a Kiswahili teacher on site checks all Kiswahili (named nowhere in this
  repository). Axel checks the content by reading the English. Until checked, Kiswahili is
  unchecked and never shown as checked; the column `checked` of the glossary carries the date.
- **Unambiguous like the SMCP** (IMO Standard Marine Communication Phrases), in Kiswahili and
  English: no modal verbs that waver between ability and permission (can, may, might,
  could, should; Kiswahili *-weza*). Use an order or a prohibition instead ("Cancel only a
  factor.", "usiondoe 2"), "is it correct …?", "must" / *lazima* for duty, and give the
  reason ("si kigawo"). Not "as far as you can" but "simplify fully".
- Paths, file and folder names, script switches and make targets are English. The country
  is spelt "Tanzania".

## Typesetting

Latin Modern only, with `lualatex` via `praeambel.tex` from learning-tools (`tex/`).
`make test` may report only `lmroman*`, `latinmodern-math`, `lmmono*` (with `pdflatex`
`lm*.pfb`). Anything else is a foreign font: report it, never replace silently. A change
in learning-tools affects `aramge/mathe` too: build both.

## Two traps when typesetting

`\checkmark` exists only in Latin Modern Math: in text mode it silently disappears (log:
`Missing character`). Write it out in running text.

A `tabular` in `\merkkasten` or `\aufgabe` must allow `2\tabcolsep` ≈ 4.2 mm between
every two columns. Exercise column 114 mm, fact box 104 mm.

## Sheets

- One folder per topic: `.tex`, `.pdf`. Notes per chapter go in `notes.md`, English
  (first: `basics/glossary/notes.md`); the German notes went to aramge/mathe.
- At most three exercises per lesson sheet, otherwise `…-a` and `…-b`. If exercise and
  answer do not fit comfortably on one page, use `\loesungsseite`: writing space beats
  page count. Every exercise sheet gets the faint 5 mm grid (`raster.tex`).
- Flashcards: `\karte{ID}{question}{answer}`; attributes only in `flashcards/cards.tsv` and
  `schedule.tsv` (one `vtc` row per active card: level I–III, L for teachers). IDs are assigned by `ids.py` from learning-tools,
  `--check` checks the tables; cut-out sheets come from its `cut_out.py`, never edit them by
  hand. The card register is independent of the one in aramge/mathe since 23.12.2026; the
  same ID means nothing there.

## PDFs in git

Built PDFs are committed. `make` rebuilds everything, but byte-identical for committed
sources thanks to `SOURCE_DATE_EPOCH`. Commit the source first, then build and commit the
PDF separately, otherwise the footer carries the hash with "+".

## Tools

NixOS: what is not on the PATH is usually available via `nix shell nixpkgs#poppler-utils -c …`.

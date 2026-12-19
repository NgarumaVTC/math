# Mathematics — basics for school and vocational training

Fact sheets, worksheets and flashcards for basic mathematics: whole numbers, written
arithmetic, fractions, decimals, percentages, ratios, units, area and volume. Everything is
typeset in LaTeX for A4 and meant to be printed.

The material was written in German for one-to-one tutoring at a German grammar school
(Gymnasium, Schleswig-Holstein, years 5–7), and that is the order it follows for now. It is
meant for Ngaruma Vocational Training Centre (Kilimanjaro Region, Tanzania) as well: the
basics are the same, only the timing differs. How the topics map onto VETA Level I, the
primary school and the O-level syllabus is set out in
[curricula/tanzania/notes.de.org](curricula/tanzania/notes.de.org).

## Languages

- **German** (`….de.tex`) is the original and the authoritative version.
- **Kiswahili with English terms** (`….sw.tex`) is the version for Tanzania, under
  construction since December 2026. Explanations are in Kiswahili, which the learners
  understand; every key term also appears in English, the language of the exams. Exercises
  move step by step towards exam English.
- Every key term is kept once, in the glossary
  [basics/glossary/glossary.tsv](basics/glossary/glossary.tsv): Kiswahili, English, German
  and the symbol. The sheets take their terms from there.
- Kiswahili counts as unchecked until a Kiswahili teacher in Tanzania has checked it.

The English versions of `basics/` (….en.tex) were deleted on 6 December 2026; the Kiswahili versions replace them, and the website links to these. The written methods, money (TZS) and everyday examples are adapted to Tanzania; each folder's `notes.de.org` says where. The notes themselves are German.

## Folders

| Folder | Contents |
|---|---|
| `basics/` | fact sheets, worksheets and flashcards, years 5–7; `basics/book/` binds all fact sheets into one book |
| `algebra/`, `calculus/`, `probability/` | notes and material beyond the basics |
| `teaching/` | method notes: error catalogue (F1–F10), pace, learning methods |
| `aids/` | teaching aids: memory game, letter tiles, Leitner box, calculator |
| `flashcards/` | card register (fixed IDs K0001 …) and cut-out sheets generated from the fact sheets |
| `curricula/` | summaries of curricula, German and Tanzanian |
| `lib/` | shared LaTeX preamble and layouts |
| `scripts/` | privacy check and publishing |
| `www/` | list of PDFs released on the website |

One folder per sheet: the `.tex` source, the built `.pdf`, and `notes.de.org` with origin
and what happened when the sheet was used.

## Building

Requires TeX Live with `lualatex` and `latexmk`.

```sh
make                 # build every sheet
make basics          # only the sheets under basics/
make basics/fractions/fractions.de.pdf
make test            # list embedded fonts — Latin Modern only
make check-private   # nothing private in the working tree
```

The built PDFs are committed, so every sheet can be printed without building first.

## Website

The PDFs listed in `www/release.list` are published at
**https://www.ngarumavtc.org/math/** (until December 2026 GitHub Pages under math.ngarumavtc.org,
which now redirects there). The index page is English by default, with a German version under
`/de/`; titles for both come from `www/release.list`. The web server fetches this repository every
15 minutes and runs `scripts/publish.sh site`: it builds nothing, it copies the committed PDFs and
generates the index page. Locally, `scripts/publish.sh check` runs the same
selection through the full privacy check.

## Privacy

This repository grew out of private tutoring notes. Names of pupils, their school and
anything else that identifies them stay in a separate private repository.
`scripts/check_private.py` refuses names, links into that repository and local paths. It
runs as a pre-commit and pre-push hook; enable it once per clone with

```sh
git config core.hooksPath .githooks
```

The list of blocked words is not part of this repository. Without access to it the check
fails instead of passing.

## Kwa Kiswahili

Karatasi za maelezo, mazoezi na kadi za kujifunzia hisabati ya msingi: namba nzima,
sehemu, desimali, asilimia, uwiano, vipimo, eneo na ujazo. Toleo la Kijerumani ndilo la
asili. Toleo la Kiingereza litakuwa na maneno muhimu kwa Kiswahili ndani ya maandishi.
*(Tafsiri hii bado haijakaguliwa na mzungumzaji wa Kiswahili.)*

## Licence

© 2026 Axel Ramge. [CC BY-SA 4.0](LICENSE): copy, adapt and translate freely, with
attribution and under the same licence.

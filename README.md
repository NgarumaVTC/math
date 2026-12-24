# Mathematics — basics for vocational training

Fact sheets, worksheets and flashcards for basic mathematics (*hisabati ya msingi*) at
Ngaruma Vocational Training Centre, Kilimanjaro Region, Tanzania: whole numbers, written
arithmetic, fractions, decimals, percentages, ratios, units, area and volume. Everything is
typeset in LaTeX for A4 and meant to be printed.

The finished sheets are at **https://www.ngarumavtc.org/math/**.

## Languages

- The source is **English**, and **Kiswahili always goes with it**: the learners understand
  Kiswahili, the exams are in English. Exercises come in three levels (a, b, c): at level a
  Kiswahili carries the text, at level c it is only a gloss beside exam English.
- Until December 2026 the sheets were translations of German originals (now in
  [aramge/mathe](https://github.com/aramge/mathe), independent since 23 December 2026). Since
  then English is the source and Kiswahili goes alongside; the files carry no language
  suffix (`learning-tools.conf`: `sprache=sw`, `schulart=vtc`).
- Every key term is kept once, in the glossary
  [basics/glossary/glossary.tsv](basics/glossary/glossary.tsv): English, Kiswahili, symbol.
  The sheets take their terms from there (`\begriff{id}`).
- Kiswahili counts as unchecked until a Kiswahili teacher in Tanzania has checked it.

## Folders

| Folder | Contents |
|---|---|
| `basics/` | fact sheets, worksheets and flashcards; `basics/book/` binds all fact sheets into one book |
| `teaching/` | guide for parents and guardians |
| `flashcards/` | card register (fixed IDs K0001 …), schedule, generated cut-out sheets |
| `www/` | release list and texts of the web page |
| `scripts/` | `publish.sh`, a wrapper for the web server (see there) |

## Building

Requires TeX Live with `lualatex` and `latexmk`, and
[learning-tools](https://github.com/aramge/learning-tools) (preamble, layouts, scripts),
by default next to the folder `NgarumaVTC/`; elsewhere `make TOOLS=…`.

```sh
make                 # build every sheet
make basics          # only the sheets under basics/
make test            # list embedded fonts — Latin Modern only
make check-private   # nothing private in the working tree
make www-stage       # the web page for viewing, in build/www/
make publish         # rebuild https://www.ngarumavtc.org/math/ now
```

The built PDFs are committed, so every sheet can be printed without building first.

## Website

The web server fetches this repository and learning-tools from GitHub and runs
`publish.sh site` from learning-tools. `make publish` starts this at once, after checking
that both are committed and pushed; otherwise the server does it every 15 minutes.
`publish.sh site` builds nothing: it copies the committed PDFs listed in `www/release.list` and generates
the index page from `www/site.conf`.

## Privacy

Names of learners, teachers and anyone else who could be identified stay in the private
repository `NgarumaVTC/internal`. `check_private.py` from learning-tools refuses them, using
the blocklists named in `.check-private`. It runs as a pre-commit and pre-push hook; enable
it once per clone with `git config core.hooksPath .githooks`.

## Kwa Kiswahili

Karatasi za maelezo, mazoezi na kadi za kujifunzia hisabati ya msingi: namba nzima,
sehemu, desimali, asilimia, uwiano, vipimo, eneo na ujazo. Kila karatasi ina Kiingereza na
Kiswahili pamoja. *(Tafsiri hii bado haijakaguliwa na mzungumzaji wa Kiswahili.)*

## Licence

© 2026 Axel Ramge. [CC BY-SA 4.0](LICENSE): copy, adapt and translate freely, with
attribution and under the same licence.

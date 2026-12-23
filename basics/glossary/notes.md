# Glossary: Kiswahili · English

Every key term of the basics stands exactly once, in `glossary.tsv`. From this file LaTeX
sets the learners' list (`glossary.pdf`), the review list for the Kiswahili teacher on site
(`glossary-review.pdf`) and, through `\begriff{…}`, every key term on the sheets. So the
same term reads the same everywhere, and one correction by the teacher reaches all sheets at
once. Every entry is **unchecked** until the column `checked` carries a date.

## Why two languages, in this order

Kiswahili is the language in which the learners understand. English is the language of the
exams and the common language with the trainers. The learners' list reads
Kiswahili | sign | English: start from what you know. The sign in the middle belongs to no
language and links the two columns.

The list is ordered by topic, not by the alphabet: terms are learnt in context. Two topics
stand in no syllabus as a word list:

- `hadithi`: the signal words of word problems ("how many more", "each", "at least",
  "left"). Learners who calculate well fail on them because they do not understand the
  question.
- `kusoma`: how a calculation is read aloud. Teachers dictate, and $3 \times 4$ does not read
  itself as "three times four".

English is the British English of the Tanzanian exams: HCF, not GCD; brackets; BODMAS;
decimal point. The signs are the Tanzanian ones: ×, ÷, decimal point.

## Structure

- `glossary.tsv`: `id topic en sw sym src checked note`, tab-separated, fields are LaTeX.
  `id` is fixed (English, hyphens) and used in `\begriff{id}`; never rename one, only add
  new ones. `checked` empty means unchecked, otherwise the date of the check. `note` is a
  remark in English for the review (deviations, questions).
- `topics.tsv`: the topics in their order, with a heading in Kiswahili and English. They are
  checked as well.
- `tex/begriffe.lua`, `tex/begriffe.tex` in learning-tools read both files and set the
  tables. Only with `lualatex`. latexmk sees both files as inputs; a changed list rebuilds
  the sheets.

Until 23.12.2026 both tables had a German column. It went with the German material to
aramge/mathe; learning-tools sets the list with three columns when the glossary has no `de`.

## Review

The review list is landscape, for printing: number, sign, English, Kiswahili, source, note,
and an empty column "Marekebisho / correction". `new` marks own proposals, to be checked
with special care. The numbers hold only for one printout; what counts is the version in the
footer. The correction comes back as a photo or on paper and goes into `glossary.tsv`, with
the date in `checked`.

A Kiswahili teacher on site checks the whole list. In this repository the teacher is named
only like this, never by name.

## Sources

- `LP2023`: Taasisi ya Elimu Tanzania, *Muhtasari wa Somo la Hisabati Elimu ya Msingi
  Darasa la III–VI*, 2023, the official primary syllabus (not kept in public). Takes
  precedence where it names a term.
- `LP2019`: the same series, *Muhtasari wa Somo la Hisabati, Darasa la III–VII*, 2019, in
  Kiswahili and in English (not kept in public). More detailed than 2023; hence kiasi/asili,
  MAGAZIJUTO, kigawanyo. Only what occurs there word for word counts.
- `VETA`: "Mathematics Vocabulary | Msamiati wa Hisabati", word list for the 36-week plan
  VETA Level I (Motor Vehicle Mechanics), October 2026 (not public). It says itself that it
  is no official VETA list and that terms differ by school and region.
- `Vorschlag`: own proposal, found in none of the three sources. `new` on the review list.

## Deviations

- Numerator and denominator: the VETA list has "namba ya juu / ya chini ya sehemu", the
  2019 syllabus "kiasi" and "asili" ("sehemu zenye asili moja" = fractions with the same
  denominator). The syllabus is taken, so also "asili moja" for the common denominator
  instead of "denomineta ya pamoja".
- Place value: VETA "thamani ya nafasi", 2019 syllabus "thamani ya tarakimu". Syllabus.
- HCF and LCM: the VETA list has "kigawo kikubwa cha pamoja" and "kiziduo kidogo zaidi cha
  pamoja"; the syllabus "Kigawo Kikubwa cha Shirika (KKS)" and "Kigawe Kidogo cha Shirika
  (KDS)". The syllabus is taken, also for "multiple" (`kigawe`, not `kiziduo`).
- BODMAS is called MAGAZIJUTO in the 2019 syllabus (Mabano, Gawanya, Zidisha, Jumlisha,
  Toa). The expansion is inferred, not attested; asked on the review list.

## History

Started on 29.11.2026 as an English–Kiswahili glossary for the English versions of the
basics (then `teaching/glossary/`, 70 entries). Moved to `basics/glossary/` on 06.12.2026
and extended to a three-language list: German, signs, topics, signal words, reading aloud;
184 entries, 52 of them own proposals. The glossary came first because every chapter refers
to it. German column dropped on 23.12.2026.

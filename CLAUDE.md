# Hinweise für Claude

Überblick, Ordner und Bauanleitung stehen in [README.md](README.md). Diese Datei hält fest,
was dort nicht steht oder sich leicht übersehen lässt. Dieses Verzeichnis ist das Repo; der
Elternordner `NgarumaVTC/` ist **keins**.

## Öffentlich

Das Repo ist öffentlich. Es entstand am 29.11.2026 aus dem freien Teil eines privaten
Nachhilfe-Repos, ohne dessen Historie. Dort bleiben die
Schülerinnen, ihre Schule, ihr Verein, Eltern, Termine, Abrechnung und fremdes Material.

- Keine Namen von Schülerinnen, Eltern, Lehrkräften oder Verwandten, keinen Schulnamen, keinen
  Wohnort. Im Text heißt es „eine Schülerin der 6. Klasse“, „die Mutter“, „die Lehrerin“.
- Bezugsgröße ist „Gymnasium Schleswig-Holstein, Fachanforderungen 2024“ bzw. „das
  schulinterne Fachcurriculum“, ohne die Schule zu nennen.
- Keine Links ins private Repo und keine lokalen Pfade. Was dort liegt, wird als
  „(nicht öffentlich)“ erwähnt, nicht verlinkt.
- `scripts/check_private.py` prüft das; die Sperrliste kommt aus dem privaten Repo. Vor jedem
  Commit läuft es als Hook (`git config core.hooksPath .githooks`). Meldet es etwas, wird
  umformuliert, nicht die Sperrliste gekürzt.
- Fremdes Material (Lehrpläne, Schulbücher, Abituraufgaben) kommt nicht hierher, nur Verweise.

## Sprache

- **Deutsch** (`….de.tex`) ist maßgeblich: Quelle, Erprobung mit den deutschen Schülerinnen.
- Für Tanzania gibt es **kein reines Englisch** mehr (Entscheidung vom 06.12.2026; die
  Schüler sprechen kaum Englisch). Die Fassung für die Schüler ist `….sw.tex`: Kiswahili trägt,
  Fachwörter paarweise über `\begriff{id}`. Im Einzelnen:
  - Merkblatt: Erklärung auf Kiswahili; Aufgabentext im Musterbeispiel englisch, Kommentar
    zum Lösungsweg auf Kiswahili. Oben ein Kasten mit dem Wortschatz des Kapitels.
  - Übungen in drei Stufen (Blatt a, b, c): Kiswahili mit englischen Fachwörtern → einfaches
    Englisch mit Swahili-Glosse der Signalwörter → Englisch auf Prüfungsniveau. Ein Kapitel
    mit nur einem Übungsblatt bekommt Stufe 2. Stufe 2 und 3 stehen nach `\begin{document}`
    auf `\selectlanguage{british}` (babel kennt für Swahili keine Trennmuster). Die
    `\wortleiste` darf in den `\merkkasten`; ist das Blatt auch dann zu voll, `\swneno{id}`
    hinter dem englischen Wort.
  - Lernkarten: Frage englisch, Antwort Kiswahili plus ein englischer Satz zum Laut-Sagen;
    dazu Vokabelkarten Kiswahili → English.
  - Die englischen Fassungen der Grundlagen sind am 06.12.2026 gelöscht (Git-Historie).
    `www/release.list` veröffentlicht unter dem „English file“ die `….sw.pdf`, wo es eine
    gibt (`scripts/publish.sh`), sonst die `….en.pdf`; Englisch gibt es nur noch für
    `teaching/parents-learning/` und `aids/dice-deck/`.
- **Begriffsliste** `basics/glossary/glossary.tsv` ist die einzige Quelle aller Fachwörter
  (Kiswahili, Englisch, Deutsch, Zeichen). Nie ein Fachwort von Hand ein zweites Mal
  schreiben; fehlt eins, dort ergänzen. Erklärung in `basics/glossary/notes.de.org`.
- Eine Swahili-Datei beginnt mit `% translation-of: <datei>.de.tex @ <commit>`, ebenso eine
  noch vorhandene englische.
- **Prüfung:** Kiswahili prüft vollständig eine Swahili-Lehrkraft vor Ort (im Repo ohne
  Namen). Den Inhalt prüft Axel über eine wörtliche deutsche **Rückübersetzung**, die ich zu
  jeder Swahili-Fassung liefere (nicht ins Repo). Bis zur Prüfung ist Swahili ungeprüft und
  wird nie als geprüft dargestellt; die Spalte `checked` der Begriffsliste trägt das Datum.
- Hinweise an die Lehrkräfte vor Ort: gemischt wie die Schülerblätter oder bewusst einfaches
  Englisch (kurze Sätze, ein Gedanke je Satz, die Wörter der Begriffsliste).
- **Eindeutig wie die SMCP** (IMO Standard Marine Communication Phrases), in Kiswahili und
  Englisch: keine Modalverben, die zwischen Können und Dürfen schwanken (can, may, might,
  could, should; Swahili *-weza*). Stattdessen Befehl oder Verbot („Cancel only a factor.“,
  „usiondoe 2“), „is it correct …?“, „must“ / *lazima* für Pflicht, und den Grund dazu
  („si kigawo“). Auch nicht „as far as you can“, sondern „simplify fully“.
- **Englisch** sind Pfade, Datei- und Ordnernamen, Skript-Schalter und Make-Ziele.
  **Deutsch** bleiben vorerst Prosa, `notes.de.org`, LaTeX-Makros (`\blattkopf`, `\aufgabe`,
  `\knickkante`), Farbnamen und die Dateinamen in `lib/`. Im deutschen Text deutsche
  Anführungszeichen „…“ und das Komma als Dezimaltrennung (`$3{,}58$`).
- Das Land heißt in allen Texten „Tanzania“, mit z.

## Schrift

Ausschließlich Latin Modern, gesetzt mit `lualatex` über `lib/praeambel.tex`. `make test`
darf nur `lmroman*`, `latinmodern-math`, `lmmono*` und bei `pdflatex` `lm*.pfb` melden.
Taucht etwas anderes auf, ist eine fremde Schrift hereingerutscht: melden, nicht
stillschweigend ersetzen. (Bekannt: `curricula/primary/notes.de.tex` ist ein Org-Export ohne
Präambel und fällt auf Computer Modern zurück.)

## `lib/`

`praeambel.tex` lädt jedes Dokument. `arbeitsblatt.tex` (Aufgaben links, Lösungen rechts,
senkrechte Knickkante) und `loesung-unten.tex` (Lösung unter `\knickkante` oder mit
`\loesungsseite` auf der Rückseite) **schließen sich aus**. Dazu `fusszeile.tex`,
`raster.tex`, `lernkarten.tex`, `karteikarten.tex`, `chili.tex`.
`begriffe.tex` mit `begriffe.lua` liest die Begriffsliste (`\begriff`, `\begriffstabelle`,
`\prueftabelle`; nur `lualatex`). Linien in deren `longtable` nur als `\arrayrulecolor` +
`\hline`: ein `\noalign{\color…\hrule}` nahm der Prüfliste jeden Seitenumbruch.
`kartendaten.tex` mit `kartendaten.lua` liest die Attribute der Lernkarten aus
`flashcards/cards.tsv` und `schedule.tsv` (`\kartenstufe`, `\kartenfach`; nur `lualatex`);
`lernkarten.tex` und `karteikarten.tex` laden es.

Gefunden werden sie über `TEXINPUTS` aus dem `Makefile`: `\input{praeambel}`, keine relativen
Pfade. Kein Blatt darf so heißen wie eine Datei in `lib/`.

## Blätter

- Ein Ordner je Blatt, darin `.tex`, `.pdf` und `notes.de.org`. `make` findet jedes `.tex`
  außerhalb `lib/` von allein.
- Jede `notes.de.org` beginnt mit `#+title:` und `#+author:`, hat eine Lede vor der ersten
  Überschrift und endet mit `* Herkunft` (woher, mit Datum). Gebaute Blätter haben
  `* Erprobt` — nur, was in der Stunde tatsächlich passiert ist.
- Höchstens drei Aufgaben je Stundenblatt, sonst `…-a` und `…-b`. Passen Aufgabe und Lösung
  nicht bequem auf eine Seite, `\loesungsseite` statt quetschen: Schreibraum geht vor
  Blattzahl. Mehr Stoff bekommt `\zeitplan` und `\sollbruchstelle`.
- Jeder Aufgabenzettel bekommt das schwache 5-mm-Raster (`lib/raster.tex`).
- Die Merkblätter in `basics/` sind zugleich Kapitel von `basics/book/basics-book.de.tex`:
  Weiche `\ifdefined\imbuch\else … \fi`, eine Zeile `\kapitel` im Buch, Pakete auch in dessen
  Präambel.
- Lernkarten: `\karte{ID}{Frage}{Antwort}` im Faltblatt, die Attribute (Fach, Leitidee,
  Thema; Klasse, Modul, Woche je Schulart) nur in `flashcards/cards.tsv` und
  `schedule.tsv`, nie in der Quelle. IDs (auch Nachträge `K0109.1`) vergibt
  `flashcards/ids.py`, `--check` prüft auch die Tabellen; die Ausschneidebögen erzeugt
  `flashcards/cut_out.py`, nicht von Hand ändern.
- Die zehn Fehler aus `teaching/error-catalogue/` heißen **F1 bis F10**, nie nach ihrem Rang.

## Zwei Fallen beim Setzen

`\checkmark` gibt es nur in Latin Modern Math: im Textmodus fällt es still weg (Log:
`Missing character`). Im Fließtext ausschreiben.

Eine `tabular` in `\merkkasten` oder `\aufgabe` muss `2\tabcolsep` ≈ 4,2 mm zwischen je zwei
Spalten mitrechnen. Aufgabenspalte 114 mm, Merkkasten 104 mm.

## PDFs im Git

Gebaute PDFs werden committet. `make` ohne Ziel baut alles, aber dank `SOURCE_DATE_EPOCH`
für committete Quellen byte-gleich. Erst die Quelle committen, dann bauen und das PDF
getrennt committen, sonst trägt die Fußzeile den Hash mit „+“.

## Werkzeuge

NixOS: Was nicht im Pfad liegt, gibt es meist über `nix shell nixpkgs#poppler-utils -c …`.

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

- **Deutsch** (`….de.tex`) ist maßgeblich. **Englisch** (`….en.tex`) ist die Übersetzung,
  Swahili steht inline neben den Fachwörtern. Kein `….sw.tex`.
- Eine englische Datei beginnt mit `% translation-of: <datei>.de.tex @ <commit>`.
- Swahili ist ungeprüft, bis jemand mit Swahili als Muttersprache es gelesen hat; nichts davon
  als geprüft darstellen.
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
- Lernkarten bekommen feste IDs mit `flashcards/ids.py`; die Ausschneidebögen erzeugt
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

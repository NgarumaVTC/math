# Mathematik — Grundlagen für Schule und Berufsausbildung

Merkblätter, Übungsblätter und Lernkarten zur Grundlagenmathematik: ganze Zahlen,
schriftliches Rechnen, Brüche, Dezimalzahlen, Prozente, Verhältnisse, Einheiten, Fläche und
Volumen. Alles in LaTeX für A4 gesetzt und zum Ausdrucken gedacht.

Das Material ist für Einzelnachhilfe am Gymnasium in Schleswig-Holstein (Klasse 5–7)
entstanden und folgt vorerst dessen Reihenfolge. Es soll auch am Ngaruma Vocational
Training Centre (Kilimanjaro, Tanzania) dienen: Die Grundlagen sind dieselben, nur die
Zeitpunkte nicht. Den Abgleich mit VETA Level I, Primarschule und O-Level hält
[curricula/tanzania/notes.de.org](curricula/tanzania/notes.de.org) fest.

Die fertigen Blätter stehen als PDF unter https://www.ngarumavtc.org/math/.

Die englische [README.md](README.md) ist ausführlicher und gilt für Bauen, Ordner und
Datenschutz. Kurz:

- **Deutsch** (`….de.tex`) ist das Original und maßgeblich.
- **Kiswahili** (`….sw.tex`) ist die Fassung für Tanzania: Erklärung auf Kiswahili, die
  Fachwörter auch auf Englisch, die Übungen in Stufen bis zum Prüfungsenglisch. Noch
  ungeprüft. Die englischen Fassungen sind seit 06.12.2026 gelöscht.
- `make` baut alles, `make check-private` prüft auf Privates. Einmal je Klon:
  `git config core.hooksPath .githooks`.

© 2026 Axel Ramge, [CC BY-SA 4.0](LICENSE).

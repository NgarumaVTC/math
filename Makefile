# Baut jedes Blatt im Baum nach PDF.
#
#   make                          alle Blätter
#   make -j4                      alle Blätter, vier zugleich
#   make basics                   nur die Blätter unter basics/ (ebenso algebra, calculus, …)
#   make pfad/zu/blatt.pdf        nur dieses
#   make test                     eingebettete Schriften zeigen
#   make check-private            nichts Privates im Arbeitsbaum (check_private.py aus learning-tools)
#   make clean                    Nebenprodukte entfernen, PDFs behalten
#   make check-public             freigegebene PDFs bauen und auf Privates prüfen
#   make www-stage                die Website zur Ansicht in build/www/ bereitstellen
#   make publish                  https://www.ngarumavtc.org/math/ jetzt neu bauen lassen
#
# Der Webserver baut /math/ selbst aus dem Stand auf GitHub (publish.sh site aus
# learning-tools, das er daneben holt). make publish stößt das sofort an; sonst holt er
# beides alle 15 min.
#
# make entscheidet nicht selbst, ob ein PDF veraltet ist: jedes Ziel ruft latexmk,
# und latexmk baut nur, was sich geändert hat. Es kennt alle Eingaben eines Blattes
# (auch die Dateien aus learning-tools und Bilder), vergleicht Prüfsummen statt Zeitstempeln — die nach
# einem git checkout nichts taugen — und kennt die Zahl der nötigen Durchläufe.
#
# Gebaut wird mit lualatex: es bettet Latin Modern als OpenType ein. Dieselben
# Formen wie pdflatex, dazu echtes Minus, alle Umlaute und kleinere PDFs. Die
# Präambel ist über \ifPDFTeX auch mit pdflatex baubar.

SHELL := /bin/sh
.DEFAULT_GOAL := all
# Bei -j die Ausgabe je Blatt zusammenhalten statt verschränken.
MAKEFLAGS += --output-sync=target --no-print-directory

# Präambel, Layouts und Skripte liegen im Repo learning-tools, Standard neben dem Ordner
# NgarumaVTC/ (anders: make TOOLS=…). Jedes Blatt schreibt \input{praeambel}; über
# TEXINPUTS findet es tex/ dort, ohne relative Pfade in den Quelldateien. Der abschließende
# Doppelpunkt hängt die Standardpfade an.
TOOLS ?= $(abspath $(CURDIR)/../../learning-tools)
ifeq ($(wildcard $(TOOLS)/tex/praeambel.tex),)
$(error learning-tools nicht gefunden: $(TOOLS) — TOOLS=… setzen)
endif
export TOOLS
export TEXINPUTS := $(TOOLS)/tex:$(TEXINPUTS)

ORDNER := basics teaching flashcards
QUELLEN := $(sort $(shell find . -name '*.tex' ! -path './.git/*' ! -path './build/*' -printf '%P\n'))
PDFS := $(QUELLEN:.tex=.pdf)

LATEXMK := latexmk -lualatex -interaction=nonstopmode -halt-on-error

.PHONY: all test clean FORCE $(ORDNER) check-private check-public www-stage publish

all: $(PDFS)

.SECONDEXPANSION:
$(ORDNER): $$(filter $$@/%,$$(PDFS))

# Im Ordner des Blattes bauen, damit die Nebenprodukte dort landen.
# Blätter mit Fußzeile (fusszeile.tex) bekommen den Git-Stand der Quelle
# in FUSSZEILE_GIT; -g, weil ein Commit den Hash ändert, ohne dass eine Datei
# neuer wird. Ein Buch, das Blätter mit \kapitel{Titel}{Pfad} einliest, bekommt dazu
# in FUSSZEILE_GIT_KAPITEL je Kapitel „Pfad<TAB>Stand;“ — so trägt jede Seite den Stand
# ihres Merkblatts, und eine geänderte Seite lässt sich einzeln austauschen.
#
# Reproduzierbar: Ist die Quelle committet und unverändert, gilt ihr Commit-Zeitpunkt
# als SOURCE_DATE_EPOCH. lualatex schreibt ihn als CreationDate/ModDate und leitet die
# Dokument-ID davon ab — ein neuer Lauf ergibt dann byte-gleich dasselbe PDF, und
# git status meldet nichts. \today bleibt das echte Datum (dafür bräuchte es
# FORCE_SOURCE_DATE). Ohne Commit oder mit Änderungen: Datum wie bisher.
$(PDFS): %.pdf: %.tex FORCE
	@echo "-> $<"
	@cd '$(@D)' && b='$(<F)' && erzwingen= && \
	unset SOURCE_DATE_EPOCH; \
	if [ -z "$$(git status --porcelain -- "$$b" 2>/dev/null)" ]; then \
	  epoche=$$(git log -1 --format=%ct -- "$$b" 2>/dev/null || true); \
	  [ -z "$$epoche" ] || export SOURCE_DATE_EPOCH="$$epoche"; \
	fi; \
	gitstand() { \
	  s=$$(git log -1 --format='%h %cs' -- "$$1" 2>/dev/null || true); \
	  [ -n "$$s" ] || return 0; \
	  h=$${s%% *}; \
	  [ -z "$$(git status --porcelain -- "$$1" 2>/dev/null)" ] || h="$$h+"; \
	  printf '%s · %s' "$$h" "$${s#* }"; \
	}; \
	if grep -Eq '^[[:space:]]*\\input\{(fusszeile|lernkarten)\}' "$$b"; then \
	  erzwingen=-g; \
	  FUSSZEILE_GIT=$$(gitstand "$$b"); \
	  export FUSSZEILE_GIT; \
	  FUSSZEILE_GIT_KAPITEL=; \
	  for k in $$(sed -n 's/^[[:space:]]*\\kapitel{[^}]*}{\([^}]*\)}.*/\1/p' "$$b"); do \
	    FUSSZEILE_GIT_KAPITEL="$$FUSSZEILE_GIT_KAPITEL$$k	$$(gitstand "$$k.tex");"; \
	  done; \
	  export FUSSZEILE_GIT_KAPITEL; \
	fi; \
	$(LATEXMK) $$erzwingen "$$b"

FORCE:

# -c statt -C: Nebenprodukte weg, die gebauten PDFs bleiben liegen.
clean:
	@for t in $(QUELLEN); do \
	  (cd "$$(dirname "$$t")" && latexmk -c "$$(basename "$$t")" >/dev/null 2>&1) || true; \
	done
	@echo "Nebenprodukte entfernt, PDFs behalten."

# Erwartet ausschließlich Latin Modern: lmroman*.otf und latinmodern-math.otf
# (bei pdflatex lm*.pfb). Gelesen wird das Lauf-Log, nicht das PDF: die
# Objektströme sind komprimiert, dort steht kein /BaseFont. Das Log bricht
# Zeilen nach 79 Zeichen um, darum erst tr.
test:
	@gefunden=0; \
	for l in $$(find . -name '*.log' ! -path './.git/*' | sort); do \
	  gefunden=1; \
	  printf '%s\n' "== $${l%.log}"; \
	  tr -d '\n' < "$$l" | grep -oE '[A-Za-z0-9-]+\.(pfb|otf)' | sort -u | sed 's/^/   /'; \
	done; \
	[ "$$gefunden" = 1 ] || { echo "Keine Lauf-Logs da - erst bauen."; exit 1; }

check-private:
	@$(TOOLS)/scripts/check_private.py

# --- Website ------------------------------------------------------------------------
# Nur was in www/release.list steht, geht nach https://www.ngarumavtc.org/math/. Erst die
# Liste prüfen (Pfade, Zielnamen), dann genau diese PDFs bauen, dann jedes auf gesperrte
# Wörter und private Metadaten prüfen. www-stage legt die Seite zur Ansicht in build/www/.
WWW := $(TOOLS)/scripts/publish.sh
WWW_LISTE := www/release.list
WWW_PDFS = $(shell awk -F'\t' 'NF >= 3 && $$1 !~ /^[\043\133]/ {print $$1}' $(WWW_LISTE))

check-public:
	@$(WWW) validate
	@$(MAKE) $(filter %.pdf,$(WWW_PDFS))
	@$(WWW) check

www-stage: check-public
	@$(WWW) stage build/www

# Der Server baut aus GitHub, nicht aus diesem Arbeitsbaum: darum erst prüfen, dass hier
# und in learning-tools alles committet und gepusht ist. Dann den Dienst auf dem Server
# starten (er läuft durch, bevor ssh zurückkehrt) und zeigen, welchen Stand er bereitstellt.
WWW_HOST ?= mkuu2
WWW_DIENST := ngaruma-math-sync

publish: check-public
	@for r in . $(TOOLS); do \
	  git -C "$$r" diff --quiet HEAD || { echo "$$r: nicht committet"; exit 1; }; \
	  git -C "$$r" fetch --quiet origin main; \
	  [ "$$(git -C "$$r" rev-parse HEAD)" = "$$(git -C "$$r" rev-parse FETCH_HEAD)" ] \
	    || { echo "$$r: HEAD ist nicht origin/main - erst pushen"; exit 1; }; \
	done
	@ssh $(WWW_HOST) sudo systemctl start $(WWW_DIENST)
	@ssh $(WWW_HOST) readlink /var/lib/ngaruma-math/current \
	  | sed 's|^|veröffentlicht: https://www.ngarumavtc.org/math/ (|; s|$$|)|'

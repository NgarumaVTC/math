# Baut jedes Blatt im Baum nach PDF.
#
#   make                          alle Blätter
#   make -j4                      alle Blätter, vier zugleich
#   make basics                   nur die Blätter unter basics/ (ebenso algebra, calculus, …)
#   make pfad/zu/blatt.pdf        nur dieses
#   make test                     eingebettete Schriften zeigen
#   make check-private            nichts Privates im Arbeitsbaum (scripts/check_private.py)
#   make clean                    Nebenprodukte entfernen, PDFs behalten
#   make check-public             freigegebene PDFs bauen und auf Privates prüfen
#   make publish-dry              wie publish, aber nur Trockenlauf (= make publish DRY=1)
#   make publish                  freigegebene PDFs nach https://www.ramge-pm.de/math/
#
# make entscheidet nicht selbst, ob ein PDF veraltet ist: jedes Ziel ruft latexmk,
# und latexmk baut nur, was sich geändert hat. Es kennt alle Eingaben eines Blattes
# (auch lib/ und Bilder), vergleicht Prüfsummen statt Zeitstempeln — die nach
# einem git checkout nichts taugen — und kennt die Zahl der nötigen Durchläufe.
#
# Gebaut wird mit lualatex: es bettet Latin Modern als OpenType ein. Dieselben
# Formen wie pdflatex, dazu echtes Minus, alle Umlaute und kleinere PDFs. Die
# Präambel ist über \ifPDFTeX auch mit pdflatex baubar.

SHELL := /bin/sh
.DEFAULT_GOAL := all
# Bei -j die Ausgabe je Blatt zusammenhalten statt verschränken.
MAKEFLAGS += --output-sync=target --no-print-directory

# Jedes Blatt schreibt \input{praeambel}, liegt aber drei bis vier Ebenen tief.
# Über TEXINPUTS findet es die gemeinsame Präambel, ohne relative Pfade in den
# Quelldateien. Der abschließende Doppelpunkt hängt die Standardpfade an.
export TEXINPUTS := $(CURDIR)/lib:$(TEXINPUTS)

ORDNER := basics algebra calculus probability teaching aids flashcards curricula templates
QUELLEN := $(sort $(shell find . -name '*.tex' ! -path './lib/*' ! -path './.git/*' ! -path './build/*' -printf '%P\n'))
PDFS := $(QUELLEN:.tex=.pdf)

LATEXMK := latexmk -lualatex -interaction=nonstopmode -halt-on-error

.PHONY: all test clean FORCE $(ORDNER) check-private check-public www-stage publish publish-dry

all: $(PDFS)

.SECONDEXPANSION:
$(ORDNER): $$(filter $$@/%,$$(PDFS))

# Im Ordner des Blattes bauen, damit die Nebenprodukte dort landen.
# Blätter mit Fußzeile (lib/fusszeile.tex) bekommen den Git-Stand der Quelle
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
	@scripts/check_private.py

# --- Veröffentlichen ---------------------------------------------------------------
# Nur was in www/release.list steht, geht nach https://www.ramge-pm.de/math/. Erst die
# Liste prüfen (Pfade, Zielnamen), dann genau diese PDFs bauen, dann jedes auf gesperrte
# Wörter und private Metadaten prüfen. Bereitgestellt wird in
# build/www/, nie aus dem Repo selbst. Übertragen wird mit www-publish aus dem
# homelab-Repo (rsync --delete); dessen Pfad kommt aus der Umgebung: WWW_PUBLISH=… make publish.
WWW := scripts/publish.sh
WWW_LISTE := www/release.list
WWW_PDFS = $(shell awk -F'\t' 'NF >= 3 && $$1 !~ /^[\043\133]/ {print $$1}' $(WWW_LISTE))
WWW_PUBLISH ?= www-publish

check-public:
	@$(WWW) validate
	@$(MAKE) $(filter %.pdf,$(WWW_PDFS))
	@$(WWW) check

www-stage: check-public
	@$(WWW) stage build/www

publish: www-stage
	@command -v '$(WWW_PUBLISH)' >/dev/null || { echo "www-publish fehlt: WWW_PUBLISH=… setzen"; exit 1; }
	@'$(WWW_PUBLISH)' $(if $(DRY),-n) build/www math

publish-dry:
	@$(MAKE) publish DRY=1

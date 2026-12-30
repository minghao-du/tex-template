# Makefile wrapper for latexmk
# Provides simple commands for common LaTeX build tasks

# Default PDF viewer for `make auto` — override with `PDF_VIEWER=...`
UNAME_S := $(shell uname -s)
ifeq ($(UNAME_S),Darwin)
    PDF_VIEWER ?= open -a Skim
else
    PDF_VIEWER ?= zathura
endif

.PHONY: all pdf draft pdf-figures continuous cont auto clean cleanall diff help

# Default target - build the PDF
all: pdf

# Build the main PDF (without building figures)
pdf:
	latexmk

draft:
	latexmk -jobname=draft -pretex='\def\ShowDraftLabels{1}' main.tex

# Build PDF figures from SVG sources
pdf-figures:
	@echo "Converting SVG figures to PDF..."
	@mkdir -p figures
	@set -e; for svg in prep-figures/*.svg; do \
		if [ -f "$$svg" ]; then \
			pdf="figures/$$(basename "$$svg" .svg).pdf"; \
			echo "Converting $$svg to $$pdf"; \
			inkscape --export-area-drawing --export-type=pdf --export-filename="$$pdf" "$$svg"; \
		fi \
	done

# Continuous compilation mode - watch for changes and rebuild
continuous: cont
cont:
	latexmk -pvc

# Open the PDF in a viewer and start continuous compilation
auto: pdf
	$(PDF_VIEWER) main.pdf &
	latexmk -pvc

# Clean auxiliary files (keep PDF)
clean:
	latexmk -c main.tex $(wildcard diff.tex)
	latexmk -c -jobname=draft main.tex

# Clean everything including PDF
cleanall:
	latexmk -C main.tex $(wildcard diff.tex)
	latexmk -C -jobname=draft main.tex
	rm -f diff.tex diff.pdf

# Generate diff against previous version
# Usage: make diff
# Assumes versions/v1.tex exists
diff:
	@if [ ! -f versions/v1.tex ]; then \
		echo "Error: versions/v1.tex not found"; \
		echo "Save a previous manuscript revision there before comparing"; \
		exit 1; \
	fi
	latexdiff --config="PICTUREENV=(?:figure|DIFnomarkup|align)[\w\d*@]*" \
		--floattype=FLOATSAFE --math-markup=off -t CTRADITIONAL \
		versions/v1.tex main.tex > diff.tex
	latexmk diff.tex

# Help message
help:
	@echo "LaTeX Makefile - Available targets:"
	@echo "  make [pdf]      - Build main.pdf without internal labels"
	@echo "  make draft      - Build draft.pdf with internal labels"
	@echo "  make pdf-figures - Convert SVG figures to PDF"
	@echo "  make cont       - Continuous compilation (watch for changes)"
	@echo "  make auto       - Open PDF in viewer (Skim/Zathura) and run continuous compilation"
	@echo "  make clean      - Remove auxiliary files (keep PDF)"
	@echo "  make cleanall   - Remove build files and manuscript PDFs"
	@echo "  make diff       - Generate diff PDF against versions/v1.tex"
	@echo "  make help       - Show this help message"

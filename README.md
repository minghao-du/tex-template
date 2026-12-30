# LaTeX template for research papers

Build the example in this checkout with `make pdf`, or use the optional initializer to start a paper in an existing research project. Both use Make and a LaTeX distribution with pdfLaTeX, BibTeX and [latexmk](https://www.cantab.net/users/johncollins/latexmk/).

## Start a paper

Run this once from the research project root.

```sh
/path/to/tex-template/scripts/init.sh manuscript
cd manuscript
make pdf
```

Choose a new destination whose parent already exists. The initializer copies the preamble, build files and local collaboration rules once. It creates no link back to the template. The example text, references, figures, revision history and GitHub workflow stay here. The new directory belongs to your project and needs no separate Git repository, template checkout or writing software to build.

The first PDF contains a blank page. Replace `\null` in `main.tex` with your first passage. Add verified entries to `main.bib` and uncomment both bibliography lines with the first citation.

## Manuscript format

The template uses 12 pt Latin Modern on US Letter with one-inch margins and continuous line numbers.

The abstract, body and references default to 1.5 line spacing in both PDFs. To change the spacing, edit the option in `\usepackage[onehalfspacing]{setspace}` near the top of `main.tex`. Choose `singlespacing`, `onehalfspacing` or `doublespacing`. Figure and table captions stay single-spaced.

Leave a blank line before each figure or table so that the line number stays beside the preceding paragraph. For numbered lines in displayed equations, use `lineno` version 5 or later with built-in `amsmath` support.

Use `\autoref{fig:sample}` for a linked figure name and number, `\eqref{eq:key}` for an equation number and `\cite{key}` for a numbered citation. BibTeX's `unsrturl` style numbers references in order of first citation and retains URL and DOI links. To print all links in black, replace `colorlinks,allcolors=LinkBlue` with `hidelinks` in the preamble.

## Write together

Adapt the [collaboration rules](AGENTS.md) and LaTeX settings to your project and journal. For peer review, update `main.tex` and keep the response in a separate Markdown or TeX file.

If you use paper-craft, consult its scientific writing guidance there. Authors can supply their own style preferences separately. The initializer copies neither into a new paper.

## Build and compare

Run commands from the directory containing `main.tex`. Use one build or watcher at a time.

- `make pdf` builds `main.pdf` without internal label names. Use `make cont` for continuous compilation or `make auto` to also open a viewer (override with `PDF_VIEWER=...`).
- `make draft` builds a separate `draft.pdf` showing internal labels such as `fig:sample`. Run `make pdf draft` to refresh both PDFs from the same source.
- Place ready-to-use PDF figures in `figures/`. For SVG artwork, `make pdf-figures` uses Inkscape to convert each `prep-figures/NAME.svg` to `figures/NAME.pdf`. **Reserve these output names** because conversion overwrites matching files. Include required figures when sharing the manuscript.
- To compare revisions, save a genuine earlier `main.tex` as `versions/v1.tex` before editing. Run `make diff` with [latexdiff](https://ctan.org/pkg/latexdiff) installed to generate `diff.pdf`.
- `make clean` removes auxiliary files. `make cleanall` also removes the manuscript, draft and comparison PDFs. Both preserve figures.

## Template repository

Keep the shared preamble above `% BEGIN EXAMPLE` in `main.tex`. The initializer replaces everything from that marker onward. GitHub Actions builds the example on pushes and pull requests to `main` and uploads the timestamped PDF as the `paper-pdf` artifact.

## Acknowledgements

This LaTeX template draws on Erick Matsen’s [bipartite](https://github.com/matsen/bipartite) and his [workflow introduction](https://matsen.group/general/2026/06/06/bipartite.html).

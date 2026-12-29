# LaTeX template for research papers

Build the example in this checkout with `make pdf`, or use the optional initializer to start a paper in an existing research project. Both use Make and a LaTeX distribution with pdfLaTeX, BibTeX and [latexmk](https://www.cantab.net/users/johncollins/latexmk/).

## Start a paper

Run this once from the research project root.

```sh
/path/to/tex-template/scripts/init.sh manuscript
cd manuscript
make pdf
```

Choose a new destination whose parent already exists. The initializer copies the preamble, local build files and writing rules. The example text, references, figures, revision history and GitHub workflow stay here. The new directory belongs to your project and needs no separate Git repository, template checkout or writing software to build.

The first PDF contains a blank page. Replace `\null` in `main.tex` with your first passage. Add verified entries to `main.bib` and uncomment both bibliography lines with the first citation.

## Write together

Adapt the local [English style guide](misc/writing_guidelines.md), [collaboration rules](AGENTS.md) and LaTeX settings to your project and journal. Draft sections in any order. Keep one sentence per source line and preserve signed comments such as `%XY` verbatim. Polishing preserves meaning. When authors request scientific changes, verify the evidence and explain changes to claims.

For peer review, update `main.tex` and keep the response in a separate Markdown or TeX file. See [Bill Noble’s advice on responding to reviewers](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1005730).

## Build and compare

Run commands from the directory containing `main.tex`. Use one build or watcher at a time.

- `make pdf` builds `main.pdf`. Use `make cont` for continuous compilation or `make auto` to also open a viewer (override with `PDF_VIEWER=...`).
- Place ready-to-use PDF figures in `figures/`. For SVG artwork, `make pdf-figures` uses Inkscape to convert each `prep-figures/NAME.svg` to `figures/NAME.pdf`. **Reserve these output names** because conversion overwrites matching files. Include required figures when sharing the manuscript.
- To compare revisions, save a genuine earlier `main.tex` as `versions/v1.tex` before editing. Run `make diff` with [latexdiff](https://ctan.org/pkg/latexdiff) installed to generate `diff.pdf`.
- `make clean` removes auxiliary files. `make cleanall` also removes manuscript and comparison PDFs. Both preserve figures.

## Template repository

Keep the shared preamble above `% BEGIN EXAMPLE` in `main.tex`. The initializer replaces everything from that marker onward. GitHub Actions builds the example on pushes and pull requests to `main` and uploads the timestamped PDF as the `paper-pdf` artifact.

## Acknowledgements

This LaTeX template draws on Erick Matsen’s [bipartite](https://github.com/matsen/bipartite) and his [workflow introduction](https://matsen.group/general/2026/06/06/bipartite.html).

# Working on this manuscript

Follow the project's collaboration agreements and journal requirements. Authors can adapt these local conventions as the paper develops.

## Writing and collaboration

Read [the writing guidelines](misc/writing_guidelines.md) before drafting or revising English prose.

- Work on the requested passage. Keep prose in `main.tex` with one sentence per line and references in `main.bib`.
- Preserve facts, attribution and uncertainty during copyediting. Flag suspected errors. For authorized scientific revisions, verify the evidence and explain any changes to claims.
- Discuss major changes to structure or notation with co-authors first.
- Preserve all signed comments (such as `%XY` or `%AB`) verbatim, including when rewriting adjacent text. Report which comments you addressed and leave removal to their authors.
- Place new comments directly above the relevant text. Agents sign their own notes with `%CC`. Ordinary unsigned notes may be edited.

## Building locally

Check for a watcher before building or cleaning. Run `pgrep -fl 'latexmk -pvc'` and check each working directory with `lsof -a -p <PID> -d cwd -Fn`. If a watcher is running here, let it rebuild and inspect `main.log` for errors and undefined references. Concurrent builds or cleanup can corrupt auxiliary files or stop the watcher.

- Run `make pdf` to build `main.pdf`. Use `make cont` to watch for changes or `make auto` to open a viewer as well. Run `make help` for all targets.
- Keep supplied PDF figures in `figures/`. Before running `make pdf-figures`, check for name conflicts. Inkscape overwrites `figures/NAME.pdf` for each `prep-figures/NAME.svg`.
- Use `make diff` only with a genuine earlier manuscript saved as `versions/v1.tex`. Preserve that baseline when editing.
- Use `make clean` for auxiliary files. `make cleanall` also removes manuscript and comparison PDFs. Both leave figure files intact.

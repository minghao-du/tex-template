#!/bin/sh
# Run from the research project with the path of a new manuscript directory.
set -eu

if [ "$#" -ne 1 ] || [ -z "$1" ]; then
    echo "Usage: $0 NEW_DIRECTORY" >&2
    exit 2
fi
case "$1" in
    /*) dest=$1 ;;
    *)  dest=$PWD/$1 ;;
esac
CDPATH='' cd "$(dirname "$0")/.."

# Keep the demo and new papers on the same preamble without copying demo content.
preamble=$(awk '
    /^% BEGIN EXAMPLE$/ { found = 1; exit }
    { print }
    END { if (!found) exit 1 }
' main.tex) || { echo "Cannot extract the preamble from main.tex" >&2; exit 1; }

# A single mkdir refuses existing directories, files and symlinks.
mkdir "$dest"
# Roll back only files created by this initializer on a failed copy or write.
cleanup() {
    rm -f "$dest/Makefile" "$dest/.latexmkrc" "$dest/.gitignore" "$dest/AGENTS.md" \
        "$dest/misc/writing_guidelines.md" "$dest/.claude/rules/writing.md" \
        "$dest/main.bib" "$dest/main.tex"
    rmdir "$dest/figures" "$dest/prep-figures" "$dest/versions" "$dest/misc" \
        "$dest/.claude/rules" "$dest/.claude" "$dest" 2>/dev/null || :
}
trap cleanup EXIT
trap 'exit 1' HUP INT TERM

mkdir "$dest/.claude" "$dest/.claude/rules"
mkdir "$dest/figures" "$dest/prep-figures" "$dest/versions" "$dest/misc"
cp Makefile .latexmkrc .gitignore AGENTS.md "$dest/"
cp .claude/rules/writing.md "$dest/.claude/rules/"
cp misc/writing_guidelines.md "$dest/misc/"
: > "$dest/main.bib"
{
    printf '%s\n\n' "$preamble"
    cat <<'TEX'
% Add the title and authors when available.
\date{}
\begin{document}
\null % Replace this blank page with the first passage.

% Uncomment both lines with the first citation.
% \bibliographystyle{plainurl}
% \bibliography{main}
\end{document}
TEX
} > "$dest/main.tex"
trap - EXIT HUP INT TERM

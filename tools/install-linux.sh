#!/bin/sh
# Instalacja zależności LaTeX na Ubuntu/Debian (apt) lub Fedorze (dnf).
set -eu

if [ "$(id -u)" -eq 0 ]; then SUDO=""; else SUDO="sudo"; fi

if command -v apt-get >/dev/null 2>&1; then
    echo "--- Ubuntu/Debian: apt ---"
    $SUDO apt-get update
    $SUDO apt-get install -y --no-install-recommends \
        make latexmk biber python3-pygments \
        texlive-luatex texlive-lang-polish texlive-bibtex-extra \
        texlive-latex-extra texlive-fonts-recommended
elif command -v dnf >/dev/null 2>&1; then
    echo "--- Fedora: dnf ---"
    $SUDO dnf install -y \
        make latexmk biber python3-pygments \
        texlive-luatex texlive-polyglossia texlive-hyphen-polish \
        'tex(luavlna.sty)' 'tex(biblatex.sty)' 'tex(iso-numeric.bbx)' \
        'tex(csquotes.sty)' 'tex(minted.sty)' 'tex(enumitem.sty)' \
        'tex(multirow.sty)' 'tex(appendix.sty)' 'tex(pdfpages.sty)' \
        'tex(titlesec.sty)' 'tex(unicode-math.sty)'
else
    echo "Nieobsługiwany menedżer pakietów (wymagany apt-get lub dnf)." >&2
    echo "Zainstaluj ręcznie: LuaLaTeX (TeX Live >= 2022), latexmk, biber, Pygments." >&2
    exit 1
fi

echo "--- Gotowe. Sprawdź: make doctor, potem: make ---"

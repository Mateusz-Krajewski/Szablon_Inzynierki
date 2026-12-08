# Kompilacja pracy dyplomowej — LuaLaTeX + biber + katalog build/
# pdf_mode: 4 = lualatex, 5 = xelatex (patrz /usr/share/doc/latexmk/examples/)
$pdf_mode = 4;
$out_dir = 'build';
$bibtex_use = 2;

$lualatex = 'lualatex -shell-escape -interaction=nonstopmode -synctex=1 %O %S';

$clean_ext = 'acn acr alg bbl bcf blg brf fdb_latexmk fls glg glo gls ist lof log lot out run.xml toc synctex.gz';
$clean_full_ext = 'acn acr alg bbl bcf blg brf fdb_latexmk fls glg glo gls ist lof log lot out run.xml toc synctex.gz';

# Podkatalogi w build/ wymagane przez \include i cache minted —
# dzięki temu `latexmk` działa tak samo z `make`, jak i z edytora (LaTeX Workshop).
use File::Path qw(make_path);
make_path('build/.minted', map { "build/$_" } qw(chapters pages appendices));

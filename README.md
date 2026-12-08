# Szablon pracy dyplomowej WETI PG (LaTeX)

Szablon pracy dyplomowej (inżynierskiej / magisterskiej) zgodny z formatką WETI PG
v3.0 (ZR 45/2024), przystosowany do **budowania lokalnie** jedną komendą (`make`)
i do wygodnej pracy w **VS Code + LaTeX Workshop**.

> **Licencja formatki:** formatka WETI PG jest do użytku wewnętrznego wydziału
> (patrz nagłówek `main.tex`) — nie publikuj tego repozytorium publicznie
> (GitHub public, publiczny Overleaf itp.). Trzymaj je jako prywatne.

## Struktura

```
main.tex              # plik główny — kompiluj ten plik
_formatting.cls       # klasa z formatowaniem (nie ruszaj bez potrzeby)
_bibliography.bib     # literatura (biblatex + biber, ISO 690)
chapters/             # rozdziały: 1_introduction … 4_summary (przykładowa treść z poradami)
pages/                # strona tytułowa i oświadczenie (PDF z MojaPG), streszczenia, wykaz symboli
appendices/           # dodatki (A_appendix + _formatting — nie usuwaj)
img/                  # rysunki
other/                # pliki źródłowe wstawiane do pracy (np. listingi kodu)
fonts/                # Arial (wymagany przez formatkę)
latexmkrc             # konfiguracja budowania (LuaLaTeX, biber, -shell-escape, katalog build/)
Makefile              # make / make clean / make view / make install
.vscode/              # ustawienia LaTeX Workshop + rekomendowane rozszerzenia
```

## Pierwsze kroki z szablonem

1. **Strona tytułowa i oświadczenie** — wygeneruj w MojaPG i podmień
   `pages/1_title.pdf` oraz `pages/2_statement.pdf` (nazwy plików bez zmian).
   W repo są placeholdery.
2. **Nazwa PDF** — zmień `PDF = PracaDyplomowa.pdf` w `Makefile`
   (i ten sam wpis w `.gitignore`), np. na `PracaDyplomowa_Nazwisko.pdf`.
3. **Streszczenia** — `pages/3_abstract_PL.tex`, `pages/4_abstract_ENG.tex`
   (słowa kluczowe, dziedzina OECD), oznaczenia w `pages/5_symbols.tex`.
4. **Rozdziały** — przykładowe rozdziały w `chapters/` opisują, co w nich pisać,
   i pokazują rysunki, tabele, wzory i cytowania. Własne rozdziały dodawaj jako
   nowe pliki `chapters/*.tex` i dopisuj `\include{chapters/...}` w `main.tex`.
5. **Literatura** — wpisy w `_bibliography.bib`, cytowanie `\cite{klucz}`.
   W bibliografii pojawiają się tylko pozycje zacytowane w tekście.

## Budowanie lokalnie

Wymagania: **LuaLaTeX** (TeX Live ≥ 2022), `latexmk`, `biber`, Python z **Pygments**
(dla pakietu `minted`, wymaga `-shell-escape` — jest już włączone w `latexmkrc`).

### Instalacja zależności

**Debian / Ubuntu / WSL (Ubuntu):**

```bash
make install
```

(instaluje `latexmk texlive-luatex texlive-lang-polish texlive-bibtex-extra
texlive-latex-extra texlive-fonts-recommended biber python3-pygments`, wymaga sudo).

**Fedora:**

```bash
sudo dnf install latexmk biber python3-pygments texlive-luatex texlive-polyglossia \
    texlive-hyphen-polish 'tex(luavlna.sty)' 'tex(biblatex.sty)' 'tex(iso-numeric.bbx)' \
    'tex(csquotes.sty)' 'tex(minted.sty)' 'tex(enumitem.sty)' 'tex(multirow.sty)' \
    'tex(appendix.sty)' 'tex(pdfpages.sty)' 'tex(titlesec.sty)' 'tex(unicode-math.sty)'
```

Jeśli przy budowaniu brakuje jeszcze jakiegoś pakietu (`! LaTeX Error: File 'xyz.sty' not found`),
doinstaluj go: `sudo dnf install 'tex(xyz.sty)'`. Najprostsza (ale duża, kilka GB)
alternatywa: `sudo dnf install texlive-scheme-full latexmk python3-pygments`.

**Windows (natywnie):** zainstaluj [TeX Live](https://tug.org/texlive/windows.html)
(pełny schemat — zawiera `latexmk`, `biber` i Perla) oraz Pythona i `pip install pygments`.
Zamiast `make` uruchamiaj `latexmk main.tex` (wynik: `build/main.pdf`) albo buduj z VS Code.
Prościej: użyj WSL i instrukcji dla Ubuntu.

### Budowanie

```bash
make          # → PracaDyplomowa.pdf (pliki pośrednie w build/)
make view     # zbuduj i otwórz PDF
make clean    # usuń build/, cache minted i wynikowy PDF
```

`make` wywołuje `latexmk`, który sam uruchamia LuaLaTeX i biber tyle razy, ile trzeba
(spis treści, odwołania, bibliografia). Całą konfigurację trzyma `latexmkrc` —
tego samego pliku używa VS Code, więc wynik z edytora i z terminala jest identyczny.

Błędy kompilacji: `build/main.log` (szukaj linii zaczynających się od `!`).
Przy dziwnych błędach po zmianach w bibliografii lub `minted` pomaga `make clean && make`.

## VS Code — rozszerzenia i konfiguracja

Po otwarciu folderu VS Code zaproponuje rekomendowane rozszerzenia
(`.vscode/extensions.json`) — zainstaluj je:

| Rozszerzenie | Po co |
|---|---|
| **LaTeX Workshop** (`james-yu.latex-workshop`) | budowanie, podgląd PDF, SyncTeX, podpowiedzi, lista błędów |
| **Code Spell Checker** + **Polish** (`streetsidesoftware.code-spell-checker[-polish]`) | sprawdzanie pisowni PL/EN w `.tex` |

Ustawienia w `.vscode/settings.json` (już w repo):

- **Jeden przepis budowania** — `latexmk` z `latexmkrc` (LuaLaTeX + biber + `-shell-escape`),
  dokładnie to samo co `make`. Nie wybieraj innych przepisów (pdflatex/xelatex nie zadziałają —
  formatka wymaga LuaLaTeX).
- **Plik główny** zawsze `main.tex` — możesz zapisać dowolny rozdział i i tak zbuduje się
  cała praca (`rootFile.useSubFile: false`, `doNotPrompt: true`).
- **Budowanie przy zapisie** (`autoBuild.run: onSave`); wynik w `build/main.pdf`.
- **Podgląd PDF w karcie** obok kodu: `Ctrl+Alt+V` (lub ikona TeX → *View LaTeX PDF*).
- **SyncTeX:** `Ctrl+Alt+J` — skok z kodu do miejsca w PDF; `Ctrl+klik` w podglądzie —
  skok z PDF do kodu.
- `build/` ukryty w eksploratorze, zawijanie wierszy w plikach `.tex`.

Jeśli nie chcesz budowania przy każdym zapisie (duża praca, wolniejszy komputer), zmień
`"latex-workshop.latex.autoBuild.run"` na `"never"` i buduj `Ctrl+Alt+B`.

**WSL:** otwórz repo przez rozszerzenie *WSL* (`code .` z terminala WSL) — LaTeX Workshop
uruchomi wtedy `latexmk` z dystrybucji Linuksa.

Inne edytory (TeXstudio itp.): ustaw kompilację na `latexmk` (albo
`lualatex -shell-escape` + `biber`), plik główny `main.tex`.

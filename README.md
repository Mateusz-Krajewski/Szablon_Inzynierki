# Szablon pracy dyplomowej (LaTeX)
Szablon pracy dyplomowej (inżynierskiej / magisterskiej)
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
Makefile              # make / make install / make view / make clean / make doctor
tools/                # skrypty instalacji (Linux, Windows) i diagnostyki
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

> **Katalog projektu:** wszystkie polecenia `make …` uruchamiaj w katalogu projektu
> (tam, gdzie leży `Makefile` i `main.tex`) — inaczej dostaniesz
> `make: *** No targets specified and no makefile found`. Przejdź do niego poleceniem
> `cd <ścieżka do katalogu projektu>` (np. `cd C:\Users\<Ty>\Szablon_Inzynierki` albo
> `cd ~/Szablon_Inzynierki`; ścieżkę ze spacjami weź w cudzysłów). Terminal otwarty w VS Code (*Terminal → New Terminal*) startuje
> już w katalogu projektu. Po zamknięciu i ponownym otwarciu terminala wejdź do niego jeszcze raz.

### Instalacja zależności — `make install`

`make install` (w katalogu projektu)

**Windows — pierwszy raz** `make` jeszcze nie istnieje, więc w PowerShellu:

```powershell
winget install --id ezwinports.make -e      # GNU make (dowolny katalog)
# zamknij i otwórz terminal ponownie
cd <ścieżka do katalogu projektu>
make install
# zamknij i otwórz terminal ponownie (nowy PATH)
cd <ścieżka do katalogu projektu>
make doctor
make
```

### Budowanie

```bash
cd <ścieżka do katalogu projektu>
make          # → PracaDyplomowa.pdf (pliki pośrednie w build/)
make view     # zbuduj i otwórz PDF
make clean    # usuń build/, cache minted i wynikowy PDF
make doctor   # diagnostyka narzędzi
```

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

**WSL:** otwórz repo przez rozszerzenie *WSL* (`code .` z terminala WSL, uruchomione
w katalogu projektu) — LaTeX Workshop
uruchomi wtedy `latexmk` z dystrybucji Linuksa.

Inne edytory (TeXstudio itp.): ustaw kompilację na `latexmk` (albo
`lualatex -shell-escape` + `biber`), plik główny `main.tex`.

## Windows: skrypty PowerShell są zablokowane

Błąd w stylu *„running scripts is disabled on this system”* / *„uruchamianie skryptów jest
wyłączone w tym systemie”* oznacza, że zasada *ExecutionPolicy* nie pozwala uruchamiać
skryptów `.ps1` (domyślnie Windows ma `Restricted`). `make install` omija to samo
(`-ExecutionPolicy Bypass`), ale ręczne uruchamianie skryptów wymaga zmiany.

Sprawdzenie i włączenie — w zwykłym PowerShellu, w dowolnym katalogu (bez administratora,
tylko dla Twojego konta):

```powershell
Get-ExecutionPolicy -List                                              # obecne ustawienia
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned   # potwierdź: T / Y
Get-ExecutionPolicy                                                    # powinno być RemoteSigned
```

- **Szablon pobrany jako ZIP** — pliki są oznaczone jako „z internetu” i `RemoteSigned`
  ich nie uruchomi. Odblokuj je — **w katalogu projektu** (ścieżka `tools\` jest względna):
  `cd <ścieżka do katalogu projektu>`, potem `Get-ChildItem tools\*.ps1 | Unblock-File`
- **Wartość w wierszu `MachinePolicy` lub `UserPolicy`** — zasadę wymusza administrator
  (zasady grupy, częste na komputerach uczelni/firmy). `Set-ExecutionPolicy` jej nie zmieni
  i nie zadziała wtedy nawet `make install`. Poproś administratora o `RemoteSigned` albo
  pracuj na innym komputerze lub w WSL (`make install` jak na Linuksie).

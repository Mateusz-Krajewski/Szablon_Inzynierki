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

## Start w VS Code — krok po kroku

Całą pracę prowadzisz w VS Code: klonujesz repozytorium, otwierasz folder i dalej
wszystko robisz z poziomu edytora — polecenia wpisujesz w **terminalu VS Code**.

### 0. Potrzebne programy

- **VS Code** — <https://code.visualstudio.com/>
- **Git** — Windows: <https://git-scm.com/download/win> albo w PowerShellu
  `winget install --id Git.Git -e`; Linux: `sudo apt install git` / `sudo dnf install git`.

Po instalacji Gita uruchom VS Code ponownie, żeby go wykrył.

### 1. Sklonuj repozytorium

W VS Code: `Ctrl+Shift+P` → **Git: Clone** → wklej adres
`https://github.com/Mateusz-Krajewski/Szablon_Inzynierki.git` → wybierz folder, w którym
ma powstać projekt → na pytanie *Would you like to open the cloned repository?* kliknij **Open**.

(Albo z terminala: `git clone <adres>`, potem *File → Open Folder…* i wskaż folder
`Szablon_Inzynierki`.)

> Otwieraj **folder projektu** (ten z `main.tex`), a nie pojedynczy plik ani folder nadrzędny —
> inaczej VS Code nie wczyta ustawień z `.vscode/` i budowanie nie zadziała.

### 2. Zaufaj folderowi i zainstaluj rozszerzenia

1. Na pytanie *Do you trust the authors of the files in this folder?* kliknij
   **Yes, I trust the authors** (bez tego rozszerzenia nie uruchomią kompilacji).
2. W prawym dolnym rogu pojawi się propozycja instalacji rekomendowanych rozszerzeń —
   kliknij **Install**. Jeśli jej nie widać: `Ctrl+Shift+X` → w wyszukiwarce wpisz
   `@recommended` → zainstaluj wszystkie z sekcji *Workspace Recommendations*.

| Rozszerzenie | Po co |
|---|---|
| **LaTeX Workshop** (`james-yu.latex-workshop`) | budowanie, podgląd PDF, SyncTeX, podpowiedzi, lista błędów |
| **Code Spell Checker** + **Polish** (`streetsidesoftware.code-spell-checker[-polish]`) | sprawdzanie pisowni PL/EN w `.tex` |

### 3. Otwórz terminal w VS Code

**Terminal → New Terminal** (`` Ctrl+` ``). Terminal otwiera się od razu w folderze projektu —
tam, gdzie trzeba uruchamiać wszystkie polecenia `make …`. Na Windows to PowerShell,
na Linuksie bash.

### 4. Zainstaluj LaTeX i narzędzia

Wymagania: **LuaLaTeX** (TeX Live ≥ 2022 lub MiKTeX), `latexmk`, `biber`, Python
z **Pygments** (dla pakietu `minted`) — instaluje je `make install`.

**Windows** (w terminalu VS Code):

```powershell
winget install --id ezwinports.make -e     # GNU make — tylko za pierwszym razem
```

Zamknij **całe** VS Code (*File → Exit*) i otwórz je ponownie — terminal w VS Code dostaje
nowy `PATH` dopiero po restarcie edytora (samo zamknięcie terminala nie wystarczy). Potem
w nowym terminalu:

```powershell
make install     # MiKTeX, Strawberry Perl, Python + Pygments (potwierdź okna instalatorów)
```

Znowu zamknij i otwórz VS Code, następnie:

```powershell
make doctor      # każda pozycja powinna mieć OK
```

**Linux** (Ubuntu/Debian, Fedora — w terminalu VS Code):

```bash
make install     # zapyta o hasło sudo
make doctor      # każda pozycja powinna mieć OK
```

Jeśli `make` nie istnieje: `sudo apt install make` / `sudo dnf install make`
(albo uruchom instalator bezpośrednio: `sh tools/install-linux.sh`).

### 5. Buduj i podglądaj PDF

- Otwórz `main.tex` albo dowolny rozdział z `chapters/`, zmień coś i zapisz (`Ctrl+S`) —
  praca zbuduje się automatycznie (wynik: `build/main.pdf`). Ręcznie: `Ctrl+Alt+B`.
- **Podgląd PDF** w karcie obok kodu: `Ctrl+Alt+V` (lub ikona TeX na lewym pasku →
  *View LaTeX PDF*). Odświeża się po każdym zbudowaniu.
- **SyncTeX:** `Ctrl+Alt+J` — skok z kodu do miejsca w PDF; `Ctrl+klik` w podglądzie —
  skok z PDF do kodu.
- **Błędy i ostrzeżenia:** panel *Problems* (`Ctrl+Shift+M`); pełny log: ikona TeX →
  *View Log messages*.
- Pierwsza kompilacja trwa dłużej (na Windows MiKTeX dociąga brakujące pakiety).

Gotowy plik do oddania budujesz w terminalu:

```bash
make             # → PracaDyplomowa.pdf w folderze projektu
```

### 6. Zapisuj postępy w Gicie

Panel **Source Control** (`Ctrl+Shift+G`): wpisz opis zmian → **Commit**. Jeśli trzymasz
pracę na GitHubie/GitLabie, repozytorium musi być **prywatne** (licencja formatki zabrania
publicznego udostępniania — patrz nagłówek `main.tex`).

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

## Polecenia `make`

Uruchamiaj w terminalu VS Code (w folderze projektu):

```bash
make          # → PracaDyplomowa.pdf (pliki pośrednie w build/)
make view     # zbuduj i otwórz PDF w domyślnej przeglądarce PDF
make clean    # usuń build/, cache minted i wynikowy PDF
make doctor   # diagnostyka narzędzi
make install  # instalacja zależności (Windows: winget, Linux: apt/dnf)
```

## Ustawienia VS Code w repo

Plik `.vscode/settings.json` (już w repo):

- **Jeden przepis budowania** — `latexmk` z `latexmkrc` (LuaLaTeX + biber + `-shell-escape`),
  dokładnie to samo co `make`. Nie wybieraj innych przepisów (pdflatex/xelatex nie zadziałają —
  formatka wymaga LuaLaTeX).
- **Plik główny** zawsze `main.tex` — możesz zapisać dowolny rozdział i i tak zbuduje się
  cała praca (`rootFile.useSubFile: false`, `doNotPrompt: true`).
- **Budowanie przy zapisie** (`autoBuild.run: onSave`); wynik w `build/main.pdf`.
- `build/` ukryty w eksploratorze, zawijanie wierszy w plikach `.tex`.

Jeśli nie chcesz budowania przy każdym zapisie (duża praca, wolniejszy komputer), zmień
`"latex-workshop.latex.autoBuild.run"` na `"never"` i buduj `Ctrl+Alt+B`.

**WSL (Windows):** zainstaluj rozszerzenie *WSL*, sklonuj repo w systemie plików WSL
i otwórz je poleceniem `code .` w terminalu WSL (w folderze projektu) — LaTeX Workshop
uruchomi wtedy `latexmk` z dystrybucji Linuksa (instalacja jak dla Linuksa).

Inne edytory (TeXstudio itp.): ustaw kompilację na `latexmk` (albo
`lualatex -shell-escape` + `biber`), plik główny `main.tex`.

## Rozwiązywanie problemów

- **`make` nie jest rozpoznawany** (Windows) — po `winget install` nie zrestartowano VS Code.
  Zamknij całe VS Code i otwórz ponownie.
- **`make: *** No targets specified and no makefile found`** — terminal nie jest w folderze
  projektu. Otwórz nowy terminal w VS Code (*Terminal → New Terminal*) albo przejdź do
  folderu: `cd <ścieżka do folderu projektu>` (ścieżkę ze spacjami weź w cudzysłów).
- **`lualatex`/`latexmk` nie znaleziony przy zapisie pliku** — po `make install` nie
  zrestartowano VS Code; sprawdź `make doctor`.
- **Podgląd PDF się nie aktualizuje / błąd kompilacji** — panel *Problems* (`Ctrl+Shift+M`)
  i log (ikona TeX → *View Log messages*); upewnij się, że otwarty jest folder projektu,
  a nie pojedynczy plik.

## Windows: skrypty PowerShell są zablokowane

Błąd w stylu *„running scripts is disabled on this system”* / *„uruchamianie skryptów jest
wyłączone w tym systemie”* oznacza, że zasada *ExecutionPolicy* nie pozwala uruchamiać
skryptów `.ps1` (domyślnie Windows ma `Restricted`). `make install` omija to samo
(`-ExecutionPolicy Bypass`), ale ręczne uruchamianie skryptów wymaga zmiany.

Sprawdzenie i włączenie — w terminalu VS Code (PowerShell), w dowolnym folderze
(bez administratora, tylko dla Twojego konta):

```powershell
Get-ExecutionPolicy -List                                              # obecne ustawienia
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned   # potwierdź: T / Y
Get-ExecutionPolicy                                                    # powinno być RemoteSigned
```

- **Szablon pobrany jako ZIP** — pliki są oznaczone jako „z internetu” i `RemoteSigned`
  ich nie uruchomi. Odblokuj je — **w folderze projektu** (ścieżka `tools\` jest względna):
  `Get-ChildItem tools\*.ps1 | Unblock-File`
- **Wartość w wierszu `MachinePolicy` lub `UserPolicy`** — zasadę wymusza administrator
  (zasady grupy, częste na komputerach uczelni/firmy). `Set-ExecutionPolicy` jej nie zmieni
  i nie zadziała wtedy nawet `make install`. Poproś administratora o `RemoteSigned` albo
  pracuj na innym komputerze lub w WSL (`make install` jak na Linuksie).

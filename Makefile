# ============================================================
# Budowanie pracy — działa na Linuksie (Ubuntu/Debian, Fedora) i Windows.
#   make            zbuduj PDF
#   make install    zainstaluj zależności (TeX, biber, latexmk, Pygments)
#   make view       zbuduj i otwórz PDF
#   make clean      usuń pliki kompilacji i PDF
#   make doctor     sprawdź, czy wszystkie narzędzia są dostępne
# Receptury używają tylko latexmk i perla (perl jest wymagany przez latexmk),
# więc działają zarówno w sh (Linux, Git Bash), jak i w cmd.exe (Windows).
# ============================================================

# Nazwa głównego pliku źródłowego (bez rozszerzenia .tex)
MAIN = main

# Nazwa wynikowego pliku PDF w katalogu głównym projektu
PDF = PracaDyplomowa.pdf

# Folder na pliki tymczasowe kompilacji (zgodny z latexmkrc)
BUILD_DIR = build

# --- wykrycie systemu ----------------------------------------
ifeq ($(OS),Windows_NT)
  PLATFORM := windows
  INSTALL  := powershell -NoProfile -ExecutionPolicy Bypass -File tools/install-windows.ps1
  OPEN     := cmd /c start ""
else
  PLATFORM := $(shell uname -s | tr A-Z a-z)
  INSTALL  := sh tools/install-linux.sh
  OPEN     := $(if $(filter darwin,$(PLATFORM)),open,xdg-open)
endif

# Pliki źródłowe (wildcard zamiast find — działa też na Windows)
SOURCES = $(MAIN).tex latexmkrc _formatting.cls _bibliography.bib \
          $(wildcard chapters/*.tex pages/*.tex pages/*.pdf appendices/*.tex \
                     img/* other/* fonts/*)

.PHONY: all clean view install doctor

# Domyślna reguła — buduje projekt
all: $(PDF)

$(PDF): $(SOURCES)
	latexmk -interaction=nonstopmode $(MAIN).tex
	perl -MFile::Copy -e "copy('$(BUILD_DIR)/$(MAIN).pdf', '$(PDF)') or die qq(Brak $(BUILD_DIR)/$(MAIN).pdf\n)"
	@perl -e "print qq(--- Kompilacja zakończona: $(PDF) ---\n)"

# Czyszczenie plików tymczasowych, cache minted i wynikowego PDF
clean:
	-latexmk -C $(MAIN).tex
	perl -MFile::Path=remove_tree -e "remove_tree('$(BUILD_DIR)', glob('_minted*'), glob('svg-inkscape')); unlink '$(PDF)'"

# Zbuduj i otwórz PDF w domyślnej przeglądarce
view: all
	$(OPEN) $(PDF)

# Instalacja zależności dla wykrytego systemu
install:
	$(INSTALL)

# Diagnostyka środowiska
doctor:
	@perl tools/doctor.pl

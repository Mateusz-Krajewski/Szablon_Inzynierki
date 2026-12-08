# Nazwa głównego pliku źródłowego (bez rozszerzenia .tex)
MAIN = main

# Nazwa wynikowego pliku PDF w katalogu głównym projektu
PDF = PracaDyplomowa.pdf

# Folder na pliki tymczasowe kompilacji (zgodny z latexmkrc)
BUILD_DIR = build

# Podkatalogi w build/ wymagane przez \include przy -output-directory
BUILD_SUBDIRS = chapters pages appendices

# Szukamy plików źródłowych, aby make wiedział, kiedy przebudować PDF
SOURCES = $(MAIN).tex \
          latexmkrc \
          _formatting.cls \
          _bibliography.bib \
          $(shell find chapters -name '*.tex' 2>/dev/null) \
          $(shell find pages -name '*.tex' -o -name '*.pdf' 2>/dev/null) \
          $(shell find img -type f 2>/dev/null) \
          $(shell find appendices -name '*.tex' 2>/dev/null)

.PHONY: all clean view install

# Domyślna reguła — buduje projekt
all: $(PDF)

$(PDF): $(SOURCES)
	@mkdir -p $(BUILD_DIR)/.minted $(foreach dir,$(BUILD_SUBDIRS),$(BUILD_DIR)/$(dir))
	latexmk -interaction=nonstopmode $(MAIN).tex
	@cp $(BUILD_DIR)/$(MAIN).pdf $(PDF)
	@echo "--- Kompilacja zakończona sukcesem! Wynik w: $(PDF) ---"

# Czyszczenie plików tymczasowych, cache minted i wynikowego PDF
clean:
	latexmk -C $(MAIN).tex 2>/dev/null || true
	rm -rf $(BUILD_DIR) $(PDF) _minted-$(MAIN)
	@echo "--- Pliki kompilacji i wynikowy PDF zostały usunięte ---"

# Szybki podgląd wyniku (Linux/macOS)
view: all
	@xdg-open $(PDF) 2>/dev/null || open $(PDF) 2>/dev/null || echo "Otwórz ręcznie plik: $(PDF)"

# Zależności TeX Live (Debian/Ubuntu/WSL; Fedora — patrz README)
install:
	sudo apt update
	sudo apt install -y \
		latexmk \
		texlive-luatex \
		texlive-lang-polish \
		texlive-bibtex-extra \
		texlive-latex-extra \
		texlive-fonts-recommended \
		biber \
		python3-pygments

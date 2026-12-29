# Build the presentation with the bundled Technika font.
#   make          -> main.pdf
#   make watch    -> recompile on every save
#   make fonts    -> check that Typst sees the Technika font
#   make clean    -> remove the generated PDF

TYPST ?= typst
MAIN  ?= main.typ
FLAGS := --root . --font-path fonts

.PHONY: all pdf watch fonts clean

all: pdf

pdf:
	$(TYPST) compile $(FLAGS) $(MAIN)

watch:
	$(TYPST) watch $(FLAGS) $(MAIN)

fonts:
	@$(TYPST) fonts --font-path fonts | grep -a Technika || (echo "Technika font NOT found" && exit 1)

clean:
	rm -f $(MAIN:.typ=.pdf)

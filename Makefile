# Build the decks of this repository.
#   make                         every deck (template + talks/*)
#   make talk  T=talks/<name>    one deck
#   make notes T=talks/<name>    slides + speaker notes (main-notes.pdf)
#   make new   NAME=<name>       copy the slide template to talks/<name>
#   make new-poster NAME=<name>  copy the poster template to posters/<name>
#                                (add LANDSCAPE=1 for the 4-column landscape one)
#   make fonts                   download Jost into fonts/
#   make clean
# Set ABDC_ENGINE=xelatex to build with XeLaTeX instead of LuaLaTeX.

DECKS := template $(wildcard talks/*) $(wildcard posters/*)
POSTER_SRC := posters/template$(if $(LANDSCAPE),-landscape,)

.PHONY: all talk notes new new-poster fonts clean $(DECKS)

all: $(DECKS)

$(DECKS):
	cd $@ && latexmk

talk:
	@test -n "$(T)" || (echo "usage: make talk T=talks/<name>" && exit 1)
	cd $(T) && latexmk

notes:
	@test -n "$(T)" || (echo "usage: make notes T=talks/<name>" && exit 1)
	cd $(T) && latexmk -usepretex='\def\abdcnotes{}' -jobname=main-notes main.tex

new:
	@test -n "$(NAME)" || (echo "usage: make new NAME=<yyyy-mm-short-name>" && exit 1)
	@test ! -e talks/$(NAME) || (echo "talks/$(NAME) already exists" && exit 1)
	mkdir -p talks/$(NAME)
	cp template/main.tex template/.latexmkrc talks/$(NAME)/
	cp -r template/figures talks/$(NAME)/
	@echo "Created talks/$(NAME). Edit talks/$(NAME)/main.tex, then: make talk T=talks/$(NAME)"

new-poster:
	@test -n "$(NAME)" || (echo "usage: make new-poster NAME=<yyyy-conference>" && exit 1)
	@test ! -e posters/$(NAME) || (echo "posters/$(NAME) already exists" && exit 1)
	mkdir -p posters/$(NAME)
	cp $(POSTER_SRC)/main.tex $(POSTER_SRC)/.latexmkrc posters/$(NAME)/
	cp -r $(POSTER_SRC)/figures posters/$(NAME)/
	@echo "Created posters/$(NAME). Edit posters/$(NAME)/main.tex, then: make talk T=posters/$(NAME)"

fonts:
	bash scripts/get-fonts.sh

clean:
	for d in $(DECKS); do (cd $$d && latexmk -C && latexmk -C -jobname=main-notes main.tex); done
	rm -f posters/*/main.pdf

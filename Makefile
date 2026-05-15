-include .env

VAULT        ?= $(HOME)/vault
MARP         ?= npx @marp-team/marp-cli
OUT_DIR      ?= $(HOME)/Documents/Slides
DOWNLOADS_DIR ?=
STEM = $(basename $(notdir $(FILE)))

.PHONY: help pdf html deck

help:
	@echo "Usage: make <target> FILE=relative/path/to/slides.md"
	@echo ""
	@echo "Targets:"
	@echo "  pdf    render a PDF"
	@echo "  html   render a self-contained HTML deck"
	@echo "  deck   render both PDF and HTML"
	@echo ""
	@echo "Variables (set on command line, in .env, or as environment variables):"
	@echo "  VAULT         root directory containing your slides  [$(VAULT)]"
	@echo "  OUT_DIR       output directory for rendered files    [$(OUT_DIR)]"
	@echo "  DOWNLOADS_DIR if set, PDF is also copied here       [$(if $(DOWNLOADS_DIR),$(DOWNLOADS_DIR),unset)]"
	@echo "  MARP          Marp CLI command                       [$(MARP)]"
	@echo ""
	@echo "Examples:"
	@echo "  make pdf  FILE=1-Projects/Research/talk.md"
	@echo "  make html FILE=presentations/deck.md OUT_DIR=/tmp/out"
	@echo "  make deck VAULT=~/github/my-site FILE=docs/slides.md OUT_DIR=~/github/my-site/docs"
	@echo "  make pdf  FILE=path/to/slides.md DOWNLOADS_DIR=/mnt/c/Users/you/Downloads"

pdf:
	@test -n "$(FILE)" || (echo "Error: set FILE=relative/path/to/slides.md" && exit 1)
	@mkdir -p "$(OUT_DIR)"
	$(MARP) "$(VAULT)/$(FILE)" --pdf --allow-local-files --output "$(OUT_DIR)/$(STEM).pdf"
	@if [ -n "$(DOWNLOADS_DIR)" ]; then \
		mkdir -p "$(DOWNLOADS_DIR)"; \
		cp "$(OUT_DIR)/$(STEM).pdf" "$(DOWNLOADS_DIR)/"; \
		echo "Copied to $(DOWNLOADS_DIR)/$(STEM).pdf"; \
	fi

html:
	@test -n "$(FILE)" || (echo "Error: set FILE=relative/path/to/slides.md" && exit 1)
	@mkdir -p "$(OUT_DIR)"
	$(MARP) "$(VAULT)/$(FILE)" --html --allow-local-files --output "$(OUT_DIR)/$(STEM).html"

deck: pdf html

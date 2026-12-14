.PHONY: help pdf check precommit setup

help:
	@echo "Targets:"
	@echo "  make setup      Install the git hooks"
	@echo "  make pdf        Regenerate PDFs from their respective Markdown files"
	@echo "  make check      Regenerate PDFs and fail if their text is not up to date"
	@echo "  make precommit  Run the pre-commit checks"

pdf:
	./scripts/generate-pdfs.sh

check:
	./scripts/check-pdfs.sh

precommit: check

setup:
	ln -sf ../../scripts/git-hooks/pre-commit .git/hooks/pre-commit
	ln -sf ../../scripts/git-hooks/commit-msg .git/hooks/commit-msg

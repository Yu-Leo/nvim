.PHONY: upd push

# Rewrite develop as one commit, merge into main, then sync develop.
upd:
	@set -eu; \
	if [ -n "$$(git status --porcelain)" ]; then \
		echo "Working tree must be clean. Commit or stash changes first." >&2; \
		exit 1; \
	fi; \
	stamp=$$(date +%F); \
	git fetch origin; \
	git switch main; \
	git pull --ff-only origin main; \
	git merge-base --is-ancestor main develop; \
	if git show-ref --verify --quiet "refs/tags/v$$stamp"; then \
		echo "Tag v$$stamp already exists." >&2; \
		exit 1; \
	fi; \
	git switch develop; \
	git reset --soft main; \
	git commit -m "Updates"; \
	git switch main; \
	git merge --no-ff develop -m "Updates $$stamp"; \
	git tag "v$$stamp"; \
	git switch develop; \
	git merge --ff-only main

# Push the release, then force-push rewritten develop with a lease.
push:
	@set -eu; \
	tag=$$(git describe --exact-match --tags --match 'v*' main); \
	git push origin main "refs/tags/$$tag"; \
	git push --force-with-lease origin develop

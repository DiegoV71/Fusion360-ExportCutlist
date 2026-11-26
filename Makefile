# Build from tracked files at the release tag to keep local edits out of the ZIP.
TAG ?= $(shell git describe --tags --exact-match HEAD 2>/dev/null)
ZIP = dist/ExportCutlist-$(TAG).zip

.PHONY: release-zip
release-zip:
	@test -n "$(TAG)" || { echo 'Pass TAG=vX.Y.Z or check out a release tag.' >&2; exit 1; }
	@git show "refs/tags/$(TAG):ExportCutlist.manifest" | python3 -c 'import json, sys; sys.exit(0 if json.load(sys.stdin)["version"].removeprefix("v") == sys.argv[1].removeprefix("v") else "Release tag and manifest version differ")' "$(TAG)"
	@mkdir -p dist
	git archive --format=zip --prefix=ExportCutlist/ --output="$(ZIP)" "refs/tags/$(TAG)" -- ExportCutlist.manifest ExportCutlist.py lib resources LICENSE

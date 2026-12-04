#!/usr/bin/env bash
# Copies the library into an addon: Lib/ to <addon>/Libs/ThreeLightsLib (replacing it), and the shared tools to <addon>/tools and
# <addon>/deploy.sh. Then lists the lines the addon's .toc needs, in load order, if any are missing.
# With --tools-only, for an addon that doesn't use the UI library: only the checker, the packager, the wago.tools
# downloader and deploy.sh are copied. Libs/ is left alone, and so is gen_items.py, which serves the library's item picker.
# Usage: ./sync.sh [--tools-only] <addon folder> [<addon folder> ...]
set -euo pipefail

LIB="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOOLS_ONLY=0
if [[ "${1:-}" == "--tools-only" ]]; then TOOLS_ONLY=1; shift; fi
if [[ $# -eq 0 ]]; then echo "Usage: $0 [--tools-only] <addon folder> [...]" >&2; exit 1; fi

for ADDON in "$@"; do
	ADDON="${ADDON%/}"
	TOC="$(ls "$ADDON"/*.toc 2>/dev/null | head -n 1 || true)"
	if [[ -z "$TOC" ]]; then echo "Refusing: no .toc in '$ADDON'" >&2; exit 1; fi
	if [[ $TOOLS_ONLY -eq 1 ]]; then
		if [[ -d "$ADDON/Libs/ThreeLightsLib" ]]; then
			echo "Refusing: '$ADDON' carries the library; sync it without --tools-only" >&2; exit 1
		fi
		mkdir -p -- "$ADDON/tools"
		cp -- "$LIB/tools/check.py" "$LIB/tools/package.py" "$LIB/tools/wago.py" "$ADDON/tools/"
		cp -- "$LIB/deploy.sh" "$ADDON/deploy.sh"
		echo "Synced the ThreeLightsLib $(cat "$LIB/Lib/VERSION") tools into $ADDON"
		if [[ ! -f "$ADDON/tools/project.json" ]]; then
			echo "  tools/project.json is missing: see the library's README for what goes in it."
		fi
		continue
	fi
	rm -rf -- "$ADDON/Libs/ThreeLightsLib"
	mkdir -p -- "$ADDON/Libs" "$ADDON/tools"
	cp -r -- "$LIB/Lib" "$ADDON/Libs/ThreeLightsLib"
	cp -- "$LIB/tools/check.py" "$LIB/tools/package.py" "$LIB/tools/gen_items.py" "$LIB/tools/wago.py" "$ADDON/tools/"
	cp -- "$LIB/deploy.sh" "$ADDON/deploy.sh"
	echo "Synced ThreeLightsLib $(cat "$LIB/Lib/VERSION") into $ADDON"
	MISSING=0
	while IFS= read -r file; do
		line="Libs\\ThreeLightsLib\\$file"
		if ! grep -qxF -- "$line" <(tr -d '\r' < "$TOC"); then
			if [[ $MISSING -eq 0 ]]; then echo "  Add to $(basename "$TOC"), in this order, after the file that sets LibHost:"; fi
			MISSING=1
			echo "    $line"
		fi
	done < "$LIB/Lib/load-order.txt"
	if [[ ! -f "$ADDON/tools/project.json" ]]; then
		echo "  tools/project.json is missing: see the library's README for what goes in it."
	fi
done

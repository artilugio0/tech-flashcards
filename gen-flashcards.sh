#!/usr/bin/env bash
# Generates one flashcard file per leaf heading of each deck's .md files.
# Output: flashcards/<deck>/  (tags: deck name + file name + inline #tags)
set -euo pipefail
cd "$(dirname "$0")"

decks=(
    "kubernetes"
)

for DECK in "${decks[@]}"
do
    rm -fr "./flashcards/${DECK}"
    mkdir -p "./flashcards/${DECK}"

    for F in "${DECK}"/*.md
    do
        python3 split_markdown.py "${F}" "flashcards/${DECK}/"
    done
done

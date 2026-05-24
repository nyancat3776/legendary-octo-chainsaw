#!/bin/bash
# Moves all content from ~/Downloads into /your/folder/here/
# Each item is sorted by its own last modified date.

DOWNLOADS="$HOME/Downloads"
#Put archive directory here
ARCHIVE_BASE="$HOME/your/file/path"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M")
COUNT=0

# Nothing to do if Downloads is empty
shopt -s nullglob
files=("$DOWNLOADS"/*)

to_move=()
for f in "${files[@]}"; do
    to_move+=("$f")
done

if [[ ${#to_move[@]} -eq 0 ]]; then
    echo "[$TIMESTAMP] Nothing to archive."
    exit 0
fi

for item in "${to_move[@]}"; do
    ITEM_MONTH=$(date -r "$item" +"%Y-%m")
    ARCHIVE_DIR="$ARCHIVE_BASE/$ITEM_MONTH"
    mkdir -p "$ARCHIVE_DIR"
    mv "$item" "$ARCHIVE_DIR/"
    echo "[$TIMESTAMP] Moved '$(basename "$item")' -> $ARCHIVE_DIR/"
    ((COUNT++))
done

echo "[$TIMESTAMP] Done. Archived $COUNT item(s)."

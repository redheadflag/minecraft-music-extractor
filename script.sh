#!/bin/bash

# Paths
MC_DIR="$HOME/Library/Application Support/minecraft"
INDEXES="$MC_DIR/assets/indexes"
OBJECTS="$MC_DIR/assets/objects"
OUT_DIR="$HOME/Desktop/MinecraftMusic"

# Make output folder
mkdir -p "$OUT_DIR"

# Pick the newest index file
INDEX_FILE=$(ls -t "$INDEXES" | head -n 1)

echo "Using index: $INDEX_FILE"

# Extract music entries
jq -r '.objects | to_entries[] | select(.key | test("music/")) | "\(.key) \(.value.hash)"' "$INDEXES/$INDEX_FILE" | while read -r path hash; do
    # Build source and destination paths
    SRC="$OBJECTS/${hash:0:2}/$hash"
    NAME=$(basename "$path")
    DEST="$OUT_DIR/$NAME"

    # Copy and rename
    if [ -f "$SRC" ]; then
        cp "$SRC" "$DEST"
        echo "Extracted: $NAME"
    else
        echo "Missing file for: $NAME"
    fi
done

echo "✅ Done! Check your Desktop/MinecraftMusic folder."


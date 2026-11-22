#!/bin/sh

# This script regenerates the repository structure tree in the documentation.
# It should be run whenever files or directories are added, removed, or renamed.

# Define the target file
TARGET_FILE="docs/DAILY_USE.md"

# Find the line number of the "Repository Structure" heading
# If the heading exists, trim the file up to the line right before it
if grep -q "## Repository Structure" "$TARGET_FILE"; then
  awk '/## Repository Structure/{exit} {print}' "$TARGET_FILE" | sed -e :a -e '/^\n*$/{$d;N;};/\n$/ba' > "$TARGET_FILE.tmp"
  mv "$TARGET_FILE.tmp" "$TARGET_FILE"
fi

# Append the heading and the new tree to the file
cat >> "$TARGET_FILE" << 'EOF'


## Repository Structure

This provides an overview of the configuration's layout.

```
EOF

tree -a -I '.git|result|.githooks' >> "$TARGET_FILE"
echo '```' >> "$TARGET_FILE"

echo "Repository structure in $TARGET_FILE has been updated."

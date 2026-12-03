#!/usr/bin/env bash

# Exit immediately if a command exits with a non-zero status
set -e

# Check if both arguments are provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <fr|en> <company_name>"
    echo "Example: $0 fr thales_cortaix"
    exit 1
fi

LANG="$1"
COMPANY="$2"

# Validate language argument
if [[ "$LANG" != "fr" && "$LANG" != "en" ]]; then
    echo "Error: Language must be 'fr' or 'en' (received: '$LANG')."
    exit 1
fi

TARGET_DIR="modules/${LANG}/${COMPANY}"

# Create directory if it doesn't exist (-p handles this safely)
mkdir -p "$TARGET_DIR"

# Create the 4 files safely (touch creates them if missing, updates timestamp without wiping content if existing)
FILES=("jobtitle.tex" "profile.tex" "projects.tex" "skills.tex")

for file in "${FILES[@]}"; do
    touch "${TARGET_DIR}/${file}"
done

echo "Initialized module structure at: ${TARGET_DIR}/"
ls -la "$TARGET_DIR"

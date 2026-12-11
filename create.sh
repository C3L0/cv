#!/usr/bin/env bash
set -e

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <fr|en> <company_slug>"
    echo "Example: $0 fr sia_partners"
    exit 1
fi

LANG="$1"
COMPANY="$2"

if [[ "$LANG" != "fr" && "$LANG" != "en" ]]; then
    echo "Error: Language must be 'fr' or 'en' (received: '$LANG')."
    exit 1
fi

TARGET_DIR="modules/${LANG}/${COMPANY}"
mkdir -p "$TARGET_DIR"

# Create the 3 dynamic files safely
FILES=("jobtitle.tex" "profile.tex" "skills.tex")
for file in "${FILES[@]}"; do
    touch "${TARGET_DIR}/${file}"
done

# Format CompanyName for PDF output (e.g., sia_partners -> Sia_Partners)
PDF_SUFFIX=$(echo "$COMPANY" | awk -F'_' '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) tolower(substr($i,2));}1' OFS='_')

# Append rule to Makefile if the target doesn't already exist
if ! grep -q "^${COMPANY}:" Makefile; then
    cat <<EOF >> Makefile

${COMPANY}: \$(PDF_DIR)
	\$(call build_cv,CV_Antoine_Lopez_${PDF_SUFFIX},${LANG},${TARGET_DIR})
EOF
    echo "Added '${COMPANY}' target to Makefile."
else
    echo "Target '${COMPANY}' already exists in Makefile."
fi

echo "Initialized module at: ${TARGET_DIR}/"
echo "Run 'make ${COMPANY}' once you paste the LaTeX content."
# #!/usr/bin/env bash
# 
# # Exit immediately if a command exits with a non-zero status
# set -e
# 
# # Check if both arguments are provided
# if [ "$#" -ne 2 ]; then
#     echo "Usage: $0 <fr|en> <company_name>"
#     echo "Example: $0 fr thales_cortaix"
#     exit 1
# fi
# 
# LANG="$1"
# COMPANY="$2"
# 
# # Validate language argument
# if [[ "$LANG" != "fr" && "$LANG" != "en" ]]; then
#     echo "Error: Language must be 'fr' or 'en' (received: '$LANG')."
#     exit 1
# fi
# 
# TARGET_DIR="modules/${LANG}/${COMPANY}"
# 
# # Create directory if it doesn't exist (-p handles this safely)
# mkdir -p "$TARGET_DIR"
# 
# # Create the 4 files safely (touch creates them if missing, updates timestamp without wiping content if existing)
# FILES=("jobtitle.tex" "profile.tex" "skills.tex")
# 
# for file in "${FILES[@]}"; do
#     touch "${TARGET_DIR}/${file}"
# done
# 
# echo "Initialized module structure at: ${TARGET_DIR}/"
# ls -la "$TARGET_DIR"

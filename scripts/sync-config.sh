#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

# ==========================================
# CONFIGURATION
# ==========================================
SOURCE_DIR="$HOME"
DEST_GIT_DIR="$HOME/linux-setup"
FILE_LIST="$HOME/.config/files-to-sync.txt"

# Ensure directories and files exist
if [ ! -d "$SOURCE_DIR" ]; then
    echo "❌ Error: Source directory '$SOURCE_DIR' does not exist."
    exit 1
fi

if [ ! -d "$DEST_GIT_DIR/.git" ]; then
    echo "❌ Error: Destination '$DEST_GIT_DIR' is not a valid Git repository."
    exit 1
fi

if [ ! -f "$FILE_LIST" ]; then
    echo "❌ Error: File list '$FILE_LIST' does not exist."
    exit 1
fi

# ==========================================
# 1. PREVIEW & SYNC FILES
# ==========================================
echo "🔍 Checking specific files for changes..."

# Restrict the sync to the files in the file list
DRY_RUN_OUTPUT=$(rsync -avcnO --files-from="$FILE_LIST" "$SOURCE_DIR/" "$DEST_GIT_DIR/")

# Extract just the file list by filtering out the rsync verbose headers/footers
FILES_TO_SYNC=$(echo "$DRY_RUN_OUTPUT" | grep -vE "^sending incremental file list|^building file list|^sent .* bytes|^total size is .*|^$" || true)

if [ -z "$FILES_TO_SYNC" ]; then
    echo "✅ No changed files found in the target list. Source and destination are already in sync."
    exit 0
fi

echo -e "\n📂 The following files from the list have changed and will be copied:"
echo "---------------------------------------------------"
echo "$FILES_TO_SYNC"
echo "---------------------------------------------------"

read -p "❓ See diff? (y/N): " DIFF_CONFIRM
if [[ ! "$DIFF_CONFIRM" =~ ^[Yy]$ ]]; then
    echo "Continuing..."
else 
    echo -e "\n  DIFF REVIEW: Changes to be copied:"
    echo "---------------------------------------------------"
    echo "$FILES_TO_SYNC" | while IFS= read -r FILE; do
        # Only diff actual files, skip if the item is just a directory path
        if [ -f "$SOURCE_DIR/$FILE" ]; then
            echo -e "\n📄 File: \e[1;36m$FILE\e[0m"

            # || true: diff exits with code 1 if files differ. This prevents 'set -e' from crashing the script!
            git diff --color=always "$DEST_GIT_DIR/$FILE" "$SOURCE_DIR/$FILE" || true
            
            echo "------------------------------------------------------------------"
        fi
    done
    echo -e "\n📂 Confirm the files to be copied:"
    echo "---------------------------------------------------"
    echo "$FILES_TO_SYNC"
    echo "---------------------------------------------------"
fi

echo -e "\n"
read -p "❓ Proceed with copying these files? (y/N): " COPY_CONFIRM
if [[ ! "$COPY_CONFIRM" =~ ^[Yy]$ ]]; then
    echo "🛑 Sync aborted by user."
    exit 1
fi

# Execute the actual file sync using the same target list
echo -e "\n⏳ Copying files..."
rsync -avcO --files-from="$FILE_LIST" "$SOURCE_DIR/" "$DEST_GIT_DIR/" > /dev/null
echo "✅ Files successfully copied."

# ==========================================
# 2. GIT OPERATIONS
# ==========================================
echo -e "\n⚙️ Moving to Git repository..."
cd "$DEST_GIT_DIR" || exit

if [ -z "$(git status --porcelain)" ]; then
    echo "✅ No changes to commit in the Git repository."
    exit 0
fi

echo -e "\n Current Git Status:"
git status

echo -e "\n"
read -p "❓ Proceed with staging and committing these changes? (y/N): " GIT_CONFIRM
if [[ ! "$GIT_CONFIRM" =~ ^[Yy]$ ]]; then
    echo "🛑 Git operations aborted. Files are copied but not committed."
    exit 1
fi

while true; do
    echo -e "\n"
    read -p "📝 Enter your commit message: " COMMIT_MSG
    if [ -n "$COMMIT_MSG" ]; then
        break
    else
        echo "⚠️ Commit message cannot be empty. Please try again."
    fi
done

echo -e "\n󱦟 Staging, Committing, and Pushing..."

set -x

git add .
git commit -m "$COMMIT_MSG"
git push origin main

set +x

echo -e "\n✅ Done! Changes are live on the remote repository."

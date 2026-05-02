#!/usr/bin/env bash

FIND=""
TARGET=""

for arg in "$@"; do
    case $arg in
        --find=*)
            FIND="${arg#*=}"
            ;;
        --target=*)
            TARGET="${arg#*=}"
            ;;
        *)
            echo -e "\033[1;31m[!] \033[0mUnknown argument: \033[0;32m$arg\033[0m"
            exit 1
            ;;
    esac
done

if [[ -z "$FIND" || -z "$TARGET" ]]; then
    echo -e "\033[1;31m[!] \033[0mUsage: \033[0;32mnfinder --find=\033[1;90m<\033[0;36mtext\033[1;90m> \033[0;32m--target=\033[1;90m<\033[0;36mpath\033[1;90m>\033[0m"
    exit 1
fi

echo -e "\033[1;34m[*] \033[0mSearching files WITHOUT: \033[0;32m$FIND \033[0min \033[0;32m$TARGET\033[0m"
echo

command find "$TARGET" \
    -type d -name ".git" -prune -o \
    -type f \
        ! -iname "*.png" \
        ! -iname "*.jpg" \
        ! -iname "*.jpeg" \
        ! -iname "*.gif" \
        ! -iname "*.svg" \
        ! -iname "*.webp" \
        ! -iname "*.ico" \
        ! -iname "*.pdf" \
        ! -iname "*.zip" \
        ! -iname "*.tar" \
        ! -iname "*.gz" \
        ! -iname "*.bin" \
        ! -iname "*.mp4" \
        ! -iname "*.exe" \
        ! -iname "*.elf" \
    -print0 | \
        while IFS= read -r -d '' file; do
            if command file "$file" | command grep -q "binary"; then
                continue
            fi
            if ! command grep -qF "$FIND" "$file" 2>/dev/null; then
                echo -e "\033[0;32m[+] \033[0mFile: \033[0;32m$file\033[0m"
            fi
        done
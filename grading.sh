#!/bin/bash

expected_Output="$1"
student_Output="$2"
SCORE=0

while read LINE
do
    git clone "https://github.com/CSE2307SP26/$LINE.git"
    cd "$LINE" || continue

    git checkout cipher

    commit_hash=$(git rev-list -n 1 --before="2026-02-12 10:00:00 -0600" cipher)
    git checkout "$commit_hash"

    javac Cipher.java
    java Cipher

    if [[ -f "output.txt" ]]; then
        if cmp -s "output.txt" "$expected_Output"; then
            SCORE=1
        else
            SCORE=0
        fi
    else
        SCORE=0
    fi

    echo "$LINE: $SCORE"

    cd ..
done 


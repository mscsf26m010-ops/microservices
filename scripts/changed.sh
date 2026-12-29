#!/bin/sh
# usage: changed.sh <service>   exit 0 = build it, exit 1 = skip it
# Compares with the last SUCCESSFUL build, so a failed change is not forgotten.
BASE="$GIT_PREVIOUS_SUCCESSFUL_COMMIT"
# first build, or history not available: build everything
git cat-file -e "$BASE^{commit}" 2>/dev/null || exit 0
git diff --quiet "$BASE" HEAD -- "services/$1" scripts Jenkinsfile && exit 1
exit 0

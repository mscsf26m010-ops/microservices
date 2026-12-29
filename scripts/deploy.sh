#!/bin/sh
# usage: deploy.sh <service>
set -e
TARGET="$HOME/deploy/microservices/$1"
mkdir -p "$TARGET/release-$BUILD_NUMBER"
cp "services/$1/app.sh" "$TARGET/release-$BUILD_NUMBER/"
ln -sfn "$TARGET/release-$BUILD_NUMBER" "$TARGET/current"
echo "$1 deployed: release $BUILD_NUMBER"

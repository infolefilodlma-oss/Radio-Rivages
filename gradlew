#!/bin/sh
set -e

GRADLE_VERSION="8.11.1"
GRADLE_HOME="${GRADLE_USER_HOME:-$HOME/.gradle}"
GRADLE_DIR="$GRADLE_HOME/wrapper/dists"
GRADLE_ZIP="$GRADLE_DIR/gradle-$GRADLE_VERSION-bin.zip"

if [ ! -f "$GRADLE_ZIP" ]; then
    mkdir -p "$GRADLE_DIR"
    echo "Downloading Gradle $GRADLE_VERSION..."
    curl -sL -o "$GRADLE_ZIP" "https://services.gradle.org/distributions/gradle-$GRADLE_VERSION-bin.zip"
fi

GRADLE_EXTRACT_DIR="$GRADLE_DIR/gradle-$GRADLE_VERSION"
if [ ! -d "$GRADLE_EXTRACT_DIR" ]; then
    unzip -q "$GRADLE_ZIP" -d "$GRADLE_DIR"
fi

export GRADLE_HOME="$GRADLE_EXTRACT_DIR"
exec "$GRADLE_EXTRACT_DIR/bin/gradle" "$@"

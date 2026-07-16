#!/bin/sh
##
## Gradle wrapper script for Unix
##
set -e

DIRNAME=$(cd "$(dirname "$0")" && pwd)
APP_BASE_NAME=$(basename "$0")

# Classpath
WRAPPER_JAR="$DIRNAME/gradle/wrapper/gradle-wrapper.jar"
GRADLE_DIST_URL=$(grep distributionUrl "$DIRNAME/gradle/wrapper/gradle-wrapper.properties" | cut -d= -f2 | sed 's/\\//g')

# If no jar, download it
if [ ! -f "$WRAPPER_JAR" ]; then
  echo "Downloading Gradle wrapper..."
  mkdir -p "$(dirname "$WRAPPER_JAR")"
  curl -sL "https://raw.githubusercontent.com/gradle/gradle/v8.4.0/gradle/wrapper/gradle-wrapper.jar" -o "$WRAPPER_JAR" 2>/dev/null || \
  wget -q "https://raw.githubusercontent.com/gradle/gradle/v8.4.0/gradle/wrapper/gradle-wrapper.jar" -O "$WRAPPER_JAR" 2>/dev/null || true
fi

exec "${JAVA_HOME:-}/bin/java" -jar "$WRAPPER_JAR" "$@"

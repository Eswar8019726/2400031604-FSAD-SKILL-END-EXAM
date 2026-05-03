#!/usr/bin/env sh
basedir=$(dirname "$0")

if [ -z "$JAVA_HOME" ]; then
  java=java
else
  java="$JAVA_HOME/bin/java"
fi

exec "$java" -jar "$basedir/.mvn/wrapper/maven-wrapper.jar" "$@"

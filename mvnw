#!/bin/sh
# ----------------------------------------------------------------------------
# Licensed to the Apache Software Foundation (ASF) under one
# or more contributor license agreements.  See the NOTICE file
# distributed with this work for additional information
# regarding copyright ownership.  The ASF licenses this file
# to you under the Apache License, Version 2.0 (the
# "License"); you may not use this file except in compliance
# with the License.  You may obtain a copy of the License at
#
#    https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.
# ----------------------------------------------------------------------------

# ----------------------------------------------------------------------------
# Maven Wrapper Startup Script for POSIX
# ----------------------------------------------------------------------------

if [ -z "$MAVEN_WRAPPER_VERSION" ]; then
  MAVEN_WRAPPER_VERSION="3.2.0"
fi

WRAPPER_LAUNCHER=org.apache.maven.wrapper.MavenWrapperMain

if [ -n "$MVNW_VERBOSE" ]; then
  set -x
fi

SCRIPTS_DIR=$(dirname "$0")

MAVEN_PROJECTBASEDIR="$SCRIPTS_DIR"

if [ -n "$MAVEN_PROJECTBASEDIR" ] && [ -e "$MAVEN_PROJECTBASEDIR" ]; then
  (cd "$MAVEN_PROJECTBASEDIR" || exit 1; pwd)
fi | while read -r BASEDIR; do
  if [ -z "$BASEDIR" ]; then
    break
  fi
  if [ -e "$BASEDIR"/.mvn ]; then
    MAVEN_PROJECTBASEDIR="$BASEDIR"
    break
  fi
  BASEDIR=$(dirname "$BASEDIR")
done

if [ -z "$MAVEN_PROJECTBASEDIR" ]; then
  MAVEN_PROJECTBASEDIR="$SCRIPTS_DIR"
fi

if [ -z "$MAVEN_USER_HOME" ]; then
  MAVEN_USER_HOME="$HOME/.m2"
fi

if [ -r "$MAVEN_PROJECTBASEDIR/.mvn/wrapper/maven-wrapper.properties" ]; then
  MAVEN_WRAPPER_PROPERTIES="$MAVEN_PROJECTBASEDIR/.mvn/wrapper/maven-wrapper.properties"
  MAVEN_WRAPPER_DISTRIBUTION_URL=$(grep -e '^distributionUrl=' "$MAVEN_WRAPPER_PROPERTIES" | cut -d'=' -f2-)
  MAVEN_WRAPPER_DOWNLOAD_URL=$(grep -e '^wrapperUrl=' "$MAVEN_WRAPPER_PROPERTIES" | cut -d'=' -f2-)
fi

if [ -z "$MAVEN_WRAPPER_DISTRIBUTION_URL" ]; then
  MAVEN_WRAPPER_DISTRIBUTION_URL="https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.9/apache-maven-3.9.9-bin.zip"
fi

if [ -z "$MAVEN_WRAPPER_DOWNLOAD_URL" ]; then
  MAVEN_WRAPPER_DOWNLOAD_URL="https://repo.maven.apache.org/maven2/org/apache/maven/wrapper/maven-wrapper/${MAVEN_WRAPPER_VERSION}/maven-wrapper-${MAVEN_WRAPPER_VERSION}.jar"
fi

MAVEN_WRAPPER_LAUNCHER="$MAVEN_PROJECTBASEDIR/.mvn/wrapper/maven-wrapper.jar"

if [ ! -r "$MAVEN_WRAPPER_LAUNCHER" ]; then
  echo "Downloading Maven Wrapper ${MAVEN_WRAPPER_VERSION}..."
  if [ -n "$MVNW_VERBOSE" ]; then
    echo "Downloading from: $MAVEN_WRAPPER_DOWNLOAD_URL"
  fi
  if command -v wget >/dev/null 2>&1; then
    wget "$MAVEN_WRAPPER_DOWNLOAD_URL" -O "$MAVEN_WRAPPER_LAUNCHER"
  elif command -v curl >/dev/null 2>&1; then
    curl -fsSL -o "$MAVEN_WRAPPER_LAUNCHER" "$MAVEN_WRAPPER_DOWNLOAD_URL"
  else
    echo "Cannot download Maven Wrapper; please install wget or curl." >&2
    exit 1
  fi
fi

JAVA_EXE=""
if [ -n "$JAVA_HOME" ] && [ -x "$JAVA_HOME/bin/java" ]; then
  JAVA_EXE="$JAVA_HOME/bin/java"
elif [ -x "/usr/bin/java" ]; then
  JAVA_EXE="/usr/bin/java"
elif command -v java >/dev/null 2>&1; then
  JAVA_EXE=$(command -v java)
fi

if [ -z "$JAVA_EXE" ]; then
  echo "Error: JAVA_HOME is not defined and no 'java' command could be found." >&2
  exit 1
fi

exec "$JAVA_EXE" \
  -classpath "$MAVEN_WRAPPER_LAUNCHER" \
  "-Dmaven.home=${MAVEN_USER_HOME}" \
  "-Dmaven.multiModuleProjectDirectory=${MAVEN_PROJECTBASEDIR}" \
  ${MAVEN_OPTS} \
  "$WRAPPER_LAUNCHER" "$@"

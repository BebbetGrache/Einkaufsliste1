@REM ----------------------------------------------------------------------------
@REM Licensed to the Apache Software Foundation (ASF) under one
@REM or more contributor license agreements.  See the NOTICE file
@REM distributed with this work for additional information
@REM regarding copyright ownership.  The ASF licenses this file
@REM to you under the Apache License, Version 2.0 (the
@REM "License"); you may not use this file except in compliance
@REM with the License.  You may obtain a copy of the License at
@REM
@REM    https://www.apache.org/licenses/LICENSE-2.0
@REM
@REM Unless required by applicable law or agreed to in writing,
@REM software distributed under the License is distributed on an
@REM "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
@REM KIND, either express or implied.  See the License for the
@REM specific language governing permissions and limitations
@REM under the License.
@REM ----------------------------------------------------------------------------

@REM ----------------------------------------------------------------------------
@REM Maven Wrapper startup script for Windows
@REM ----------------------------------------------------------------------------
@echo off
setlocal

set MAVEN_WRAPPER_VERSION=3.2.0

if defined MVNW_VERBOSE (
  echo on
)

set SCRIPT_DIR=%~dp0
set MAVEN_PROJECTBASEDIR=%SCRIPT_DIR%

if exist "%MAVEN_PROJECTBASEDIR%.mvn" (
  goto :projectBasedirFound
)

:searchUp
for %%i in ("%MAVEN_PROJECTBASEDIR%..") do set MAVEN_PROJECTBASEDIR=%%~fi\
if exist "%MAVEN_PROJECTBASEDIR%.mvn" goto :projectBasedirFound
if "%MAVEN_PROJECTBASEDIR%"=="%~dp0" goto :projectBasedirFound
goto :searchUp

:projectBasedirFound
if not defined MAVEN_USER_HOME (
  set MAVEN_USER_HOME=%USERPROFILE%\.m2
)

set MAVEN_WRAPPER_PROPERTIES=%MAVEN_PROJECTBASEDIR%.mvn\wrapper\maven-wrapper.properties
if exist "%MAVEN_WRAPPER_PROPERTIES%" (
  for /f "tokens=1* delims==" %%A in ('findstr /b /c:"distributionUrl=" "%MAVEN_WRAPPER_PROPERTIES%"') do set MAVEN_WRAPPER_DISTRIBUTION_URL=%%B
  for /f "tokens=1* delims==" %%A in ('findstr /b /c:"wrapperUrl=" "%MAVEN_WRAPPER_PROPERTIES%"') do set MAVEN_WRAPPER_DOWNLOAD_URL=%%B
)

if not defined MAVEN_WRAPPER_DISTRIBUTION_URL (
  set MAVEN_WRAPPER_DISTRIBUTION_URL=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.9/apache-maven-3.9.9-bin.zip
)

if not defined MAVEN_WRAPPER_DOWNLOAD_URL (
  set MAVEN_WRAPPER_DOWNLOAD_URL=https://repo.maven.apache.org/maven2/org/apache/maven/wrapper/maven-wrapper/%MAVEN_WRAPPER_VERSION%/maven-wrapper-%MAVEN_WRAPPER_VERSION%.jar
)

set MAVEN_WRAPPER_LAUNCHER=%MAVEN_PROJECTBASEDIR%.mvn\wrapper\maven-wrapper.jar

if not exist "%MAVEN_WRAPPER_LAUNCHER%" (
  echo Downloading Maven Wrapper %MAVEN_WRAPPER_VERSION%...
  powershell -NoProfile -Command "Invoke-WebRequest -Uri '%MAVEN_WRAPPER_DOWNLOAD_URL%' -OutFile '%MAVEN_WRAPPER_LAUNCHER%'"
  if errorlevel 1 (
    echo Failed to download Maven Wrapper from %MAVEN_WRAPPER_DOWNLOAD_URL%.
    exit /b 1
  )
)

if defined JAVA_HOME (
  set JAVA_EXE=%JAVA_HOME%\bin\java.exe
)

if not defined JAVA_EXE (
  for %%i in (java.exe) do set JAVA_EXE=%%~$PATH:i
)

if not exist "%JAVA_EXE%" (
  echo Error: JAVA_HOME is not defined and no 'java' command could be found.
  exit /b 1
)

"%JAVA_EXE%" -classpath "%MAVEN_WRAPPER_LAUNCHER%" ^
  "-Dmaven.home=%MAVEN_USER_HOME%" ^
  "-Dmaven.multiModuleProjectDirectory=%MAVEN_PROJECTBASEDIR%" ^
  %MAVEN_OPTS% ^
  org.apache.maven.wrapper.MavenWrapperMain %*

endlocal

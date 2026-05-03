@echo off
setlocal

set MVNW_VERBOSE=
if defined MAVEN_VERBOSE set MVNW_VERBOSE=-X

set DIRNAME=%~dp0
set M2_HOME=%DIRNAME%.mvn\wrapper\maven-wrapper.jar
set MVN_WRAPPER_JAR=%DIRNAME%.mvn\wrapper\maven-wrapper.jar
set JAVA_EXE=java

set MAVEN_OPTS=%MAVEN_OPTS%

"%JAVA_EXE%" %MVNW_VERBOSE% -jar "%MVN_WRAPPER_JAR%" %*
endlocal

@if "%DEBUG%" == "" @echo off
@rem ##########################################################################
@rem  Gradle startup script for Windows
@rem ##########################################################################

@rem Set local scope for the variables with windows NT shell
if "%OS%"=="Windows_NT" setlocal

set "JAVA_HOME=D:\tools\jdk17\jdk-17.0.12+7"

set DIRNAME=%~dp0
if "%DIRNAME%" == "" set DIRNAME=.
set APP_BASE_NAME=%~n0
set APP_HOME=%DIRNAME%

@rem Resolve any symlinks to find APP_HOME
goto sidestep
:symlink
set APP_HOME=%~dp2
:sidestep

set DIRNAME=
if "%OS%"=="Windows_NT" set "DIRNAME=%~dp0%"
if "%DIRNAME%"=="" set DIRNAME=.

@rem Add default JVM options here. You can also use JAVA_OPTS and GRADLE_OPTS
set DEFAULT_JVM_OPTS="-Xmx64m" "-Xms64m"

set APP_NAME=Gradle
set APP_ARG=%*

@rem Find java.exe
if defined JAVA_HOME goto findJavaFromJavaHome

set JAVA_EXE=java.exe
%JAVA_EXE% -version >NUL 2>&1
if "%ERRORLEVEL%" == "0" goto execute

echo ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.
echo.
echo Please set the JAVA_HOME variable in your environment to match the
echo location of your Java installation.

goto fail

:findJavaFromJavaHome
set JAVA_HOME=%JAVA_HOME:"=%
set JAVA_EXE=%JAVA_HOME%\bin\java.exe

if exist "%JAVA_EXE%" goto execute

echo ERROR: JAVA_HOME is set to an invalid directory: %JAVA_HOME%
echo.
echo Please set the JAVA_HOME variable in your environment to match the
echo location of your Java installation.

goto fail

:execute
@rem Setup the command line

set CLASSPATH=%APP_HOME%\gradle\wrapper\gradle-wrapper.jar

"%JAVA_EXE%" %DEFAULT_JVM_OPTS% %GRADLE_OPTS% -Dorg.gradle.appname="%APP_NAME%" -classpath "%CLASSPATH%" org.gradle.wrapper.GradleWrapperMain %APP_ARG%

:end
@rem End local file output.
if "%OS%"=="Windows_NT" endlocal

exit /b

:fail
exit /b 1

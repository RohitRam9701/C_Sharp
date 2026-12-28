@echo off
setlocal enabledelayedexpansion

:: ─── Usage ───────────────────────────────────────────────────────────────────
::  newcs <Category> <ProjectName>
::
::  Creates a .NET 10 console project. Root launch.json + tasks.json
::  auto-detect and build/run ANY project — no manual registration needed.
::
::  Examples:
::    newcs Basics      Calculator
::    newcs OOP         BankSystem
::    newcs DSA         BinarySearch
::
::  Categories:
::    Basics | OOP | Collections | LINQ | ExceptionHandling
::    DelegatesEventsLambda | AsyncAwait | FileIO | Generics
::    DSA | WebAPI | EFCore | Authentication | Testing | Projects
:: ─────────────────────────────────────────────────────────────────────────────

if "%~1"=="" goto :usage
if "%~2"=="" goto :usage

set SHORT=%~1
set PROJNAME=%~2
set WSROOT=%~dp0
if "%WSROOT:~-1%"=="\" set WSROOT=%WSROOT:~0,-1%
set BASEDIR=%WSROOT%\CSharp_Programs

if /i "%SHORT%"=="Basics"                set FOLDER=01_Basics
if /i "%SHORT%"=="OOP"                   set FOLDER=02_OOP
if /i "%SHORT%"=="Collections"           set FOLDER=03_Collections
if /i "%SHORT%"=="LINQ"                  set FOLDER=04_LINQ
if /i "%SHORT%"=="ExceptionHandling"     set FOLDER=05_ExceptionHandling
if /i "%SHORT%"=="DelegatesEventsLambda" set FOLDER=06_DelegatesEventsLambda
if /i "%SHORT%"=="AsyncAwait"            set FOLDER=07_AsyncAwait
if /i "%SHORT%"=="FileIO"                set FOLDER=08_FileIO
if /i "%SHORT%"=="Generics"              set FOLDER=09_Generics
if /i "%SHORT%"=="DSA"                   set FOLDER=10_DSA
if /i "%SHORT%"=="WebAPI"                set FOLDER=11_WebAPI
if /i "%SHORT%"=="EFCore"                set FOLDER=12_EFCore
if /i "%SHORT%"=="Authentication"        set FOLDER=13_Authentication
if /i "%SHORT%"=="Testing"               set FOLDER=14_Testing
if /i "%SHORT%"=="Projects"              set FOLDER=15_Projects
if not defined FOLDER set FOLDER=%SHORT%

set TARGETDIR=%BASEDIR%\%FOLDER%\%PROJNAME%
set CSPROJ=%TARGETDIR%\%PROJNAME%.csproj

if not exist "%BASEDIR%\%FOLDER%" (
    echo Error: Category folder not found: CSharp_Programs\%FOLDER%
    exit /b 1
)
if exist "%TARGETDIR%" (
    echo Error: Project already exists: %TARGETDIR%
    exit /b 1
)

echo Creating: CSharp_Programs\%FOLDER%\%PROJNAME%
dotnet new console -o "%TARGETDIR%" --force >nul 2>&1
if %ERRORLEVEL% NEQ 0 ( echo Error: dotnet new failed. & exit /b 1 )

(
    echo ^<Project Sdk="Microsoft.NET.Sdk"^>
    echo.
    echo   ^<PropertyGroup^>
    echo     ^<OutputType^>Exe^</OutputType^>
    echo     ^<TargetFramework^>net10.0^</TargetFramework^>
    echo     ^<RootNamespace^>%PROJNAME%^</RootNamespace^>
    echo     ^<AssemblyName^>%PROJNAME%^</AssemblyName^>
    echo     ^<Nullable^>enable^</Nullable^>
    echo     ^<ImplicitUsings^>enable^</ImplicitUsings^>
    echo   ^</PropertyGroup^>
    echo.
    echo ^</Project^>
) > "%CSPROJ%"

echo.
echo Done!
echo   Edit  : %TARGETDIR%\Program.cs
echo   Run   : Open Program.cs then F5 ^> "Run   ^| Current Project"
echo   Debug : Open Program.cs then F5 ^> "Debug ^| Current Project"
echo.

endlocal
exit /b 0

:usage
echo.
echo Usage:   newcs ^<Category^> ^<ProjectName^>
echo Examples:
echo   newcs Basics    Calculator
echo   newcs OOP       BankSystem
echo   newcs DSA       BinarySearch
echo.
exit /b 1

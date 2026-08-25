@echo off
REM  Build OCamlLexer.dll - OCaml as a real Scintilla/Lexilla ILexer5 lexer,
REM  plus live olint diagnostics. Needs MinGW-w64 g++ and windres in PATH.
REM  64-bit Notepad++ only.

where g++ >nul 2>&1 || (echo g++ not found - install MinGW-w64 & goto :end)

if not exist obj mkdir obj
if not exist bin mkdir bin

echo Generating config XML header...
copy /b src\config_xml_head.inc + config\OCamlLexer.xml + src\config_xml_tail.inc obj\ocaml_config_xml.h > nul
if errorlevel 1 goto :fail
echo Compiling lexer...
g++ -c -Wall -Wextra -O2 -std=c++11 -DUNICODE -D_UNICODE -Isrc -Iobj -o obj\ocaml_ilexer.o src\ocaml_ilexer.cpp
if errorlevel 1 goto :fail

echo Resource...
windres --output-format=coff src\OCamlLexer.rc -o obj\OCamlLexer.res
if errorlevel 1 goto :fail

echo Linking...
g++ -shared -static -o bin\OCamlLexer.dll obj\ocaml_ilexer.o obj\OCamlLexer.res exports.def -s -luser32
if errorlevel 1 goto :fail

echo.
echo Done: bin\OCamlLexer.dll
echo.
echo Install:
echo   1. Copy bin\OCamlLexer.dll         to  Notepad++\plugins\OCamlLexer\OCamlLexer.dll
echo   2. Restart Notepad++. The plugin writes plugins\Config\OCamlLexer.xml itself on first launch.
echo   3. "OCaml" appears in the Language menu.
echo      For linting, make sure olint is on your PATH.
goto :end

:fail
echo BUILD FAILED
:end

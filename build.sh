#!/bin/bash
# Build OCamlLexer.dll. The output is a Windows DLL, so on Linux/macOS you
# need the MinGW-w64 *cross* toolchain, not native g++. We prefer the cross
# tools when present and fall back to plain g++ on Windows (MSYS2/MinGW).

# Pick the C++ compiler: prefer the MinGW-w64 cross g++, fall back to native.
if command -v x86_64-w64-mingw32-g++ >/dev/null 2>&1; then
    CXX=x86_64-w64-mingw32-g++
elif command -v g++ >/dev/null 2>&1; then
    CXX=g++
else
    echo "No compiler found."
    echo "Linux/macOS: install the MinGW-w64 cross toolchain, e.g."
    echo "  Debian/Ubuntu : sudo apt install mingw-w64"
    echo "  Fedora        : sudo dnf install mingw64-gcc-c++"
    echo "  Arch          : sudo pacman -S mingw-w64-gcc"
    echo "  macOS (brew)  : brew install mingw-w64"
    echo "Windows: install MSYS2 + MinGW-w64 and run from the MinGW shell."
    exit 1
fi

# windres is detected independently (the cross and native names differ, and
# the version resource is cosmetic, so we carry on without it if absent).
if command -v x86_64-w64-mingw32-windres >/dev/null 2>&1; then
    WINDRES=x86_64-w64-mingw32-windres
elif command -v windres >/dev/null 2>&1; then
    WINDRES=windres
else
    WINDRES=
fi

echo "Toolchain: $CXX / ${WINDRES:-(no windres, skipping resource)}"
mkdir -p obj bin

echo "Generating config XML header..."
cat src/config_xml_head.inc config/OCamlLexer.xml src/config_xml_tail.inc > obj/ocaml_config_xml.h || exit 1

echo "Compiling..."
"$CXX" -c -Wall -Wextra -O2 -std=c++11 -DUNICODE -D_UNICODE -Isrc -Iobj -o obj/ocaml_ilexer.o src/ocaml_ilexer.cpp || exit 1

RES=
if [ -n "$WINDRES" ]; then
    echo "Resource..."
    if "$WINDRES" --output-format=coff src/OCamlLexer.rc -o obj/OCamlLexer.res 2>/dev/null; then
        RES=obj/OCamlLexer.res
    else
        echo "  (windres failed; linking without the version resource)"
    fi
fi

echo "Linking..."
"$CXX" -shared -static -o bin/OCamlLexer.dll obj/ocaml_ilexer.o $RES exports.def -s -luser32 || exit 1

echo ""
echo "Done: bin/OCamlLexer.dll"
echo "Copy to: Notepad++/plugins/OCamlLexer/OCamlLexer.dll"

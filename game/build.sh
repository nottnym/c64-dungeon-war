#!/bin/bash
# Build Dungeon War (C#64): build/dungeon.prg + build/dungeon.d64
# Kompilátor: c64u z repozitára C64U-Code (C64U-Code.Cli, docs/command-line.html) – preloží sa nanovo do build/c64u,
# aby sedel s aktuálnym prekladačom. Hranicu kódu pod obrazovkou $8400 stráži memoryLayout { code = $0801..$83FF }
# v dungeon.cs64: pri prekročení preklad zlyhá a PRG ani D64 nevzniknú.
set -e
cd "$(dirname "$0")"
mkdir -p build
rm -f build/dungeon.prg build/dungeon.d64
C64U_PROJ="../../../C64U-Code/C64U-Code.Cli/C64U-Code.Cli.csproj"
dotnet build "$C64U_PROJ" -c Release -o build/c64u -v q -nologo > build/c64u.log || { cat build/c64u.log; exit 1; }
dotnet build/c64u/c64u.dll cs64 dungeon.cs64 build/dungeon.prg --asm build/dungeon.asm \
    --d64 build/dungeon.d64 --diskname "DUNGEON WAR" --diskid DW --mainname "DUNGEON WAR"

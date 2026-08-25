# OCaml for Notepad++

An OCaml plugin for Notepad++, related to [hlasm-npp](https://github.com/Zaneham/hlasm-npp).

Note: This plugin will supersede the current Caml built in language support. That shouldn't matter too much as the last time this language was called Caml was when the Belgian techno group Technotronic released [Pump up the jam](https://www.youtube.com/watch?v=9EcjWd-O4jI)

## Highlighting

- Keywords (the OCaml manual keyword table)
- `(* nested (* comments *) *)`, with depth carried across lines
- `"strings"` and `{|quoted|}` / `{id|...|id}` strings, including multi-line
- `'c'` char literals, kept distinct from `'a` type variables
- Numbers: decimal, float, `0x` / `0o` / `0b`, `_` separators
- Capitalised identifiers (modules / constructors)
- Symbolic operators

## Folding

- `struct` / `sig` / `object` / `begin` ... `end` blocks
- Multi-line comments

## Linting

If [`olint`](https://github.com/Zaneham/Olint) is on your `PATH`, the plugin runs it on open and after every save, and draws the results inline:

- **red** squiggle for errors, **orange** for warnings, **steel** for info
- hover a squiggle to see the rule, message, and hint in a calltip

No olint, no problem, the linting just stays quiet and you keep the highlighting. There's also a **Plugins > OCaml Lexer > Lint now (olint)** command to re-run it on demand.

## Build

```sh
bash build.sh        # MinGW-w64 (cross or native g++); windres optional
# or, on Windows:  build.bat
```

Produces `bin/OCamlLexer.dll`. 64-bit Notepad++ only.

## Install

1. Copy `bin/OCamlLexer.dll` to `Notepad++\plugins\OCamlLexer\OCamlLexer.dll`
2. Restart Notepad++. The plugin writes `plugins\Config\OCamlLexer.xml` itself on first launch, so there is nothing to copy. Edit it to change the colours through Style Configurator and it will be left alone from then on.
3. **OCaml** appears in the Language menu; open a `.ml` file.

For linting, make sure `olint` is on your `PATH`.

## Not done yet

- Linting runs on open and save, not live as you type.
- Custom-delimiter `{id|...|}` strings that span lines reset at the line break.
- Lines over 8 KB are truncated for styling.

## Licence

Apache 2.0.

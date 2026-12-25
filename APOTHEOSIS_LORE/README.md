# Novel manuscript template (sci-fi fantasy)

Sister of the poetry chapbook: memoir + EB Garamond, same plates and placeholders.
Compile `main.tex` with pdfLaTeX (Overleaf default), XeLaTeX or LuaLaTeX, three times (Overleaf: Menu → Compiler → XeLaTeX).

- One file per chapter in `chapters/`; add them with `\input{chapters/...}` in main.tex.
- `\part{}` with `\partepigraph[Source]{Quote}`, `\chapter{}` / `\chapter*{Prologue}`,
  `\chapterepigraph`, `\scenehead{Place}{Date}`, `\dropcap{T}{he first} words`,
  `\scenebreak`, `\leadin{First words}`.
- In-world text: `missive` (letters), `prophecy`, `\tele{}`, `\runic{}`.
- D&D: `statblock` with `\statline`, `\abilities{STR}{DEX}{CON}{INT}{WIS}{CHA}` (modifiers computed),
  `\trait`, `\actions`; `dramatispersonae`, `lexicon` for the glossary, `\appendixsection{A}{Title}`.
- Art: `\mapplate`, `\plate`, `\illustration`, `\chapterart`; images in `illustrations/`, placeholders until then.
- Options on `\usepackage[...]{manuscript}`: `pocket` (5×8), `screen`, `nodropcaps`,
  `ornateinitials`, `manuscript` (double-spaced submission draft).
- Paper texture: `illustrations\/paper-background.jpg` sits behind every page by default in every layout, the draft included; `nopaper` turns it off.
- Two columns: `tcu` (upper half of a page), `tcl` (lower half), `tcf` (full page, runs on).

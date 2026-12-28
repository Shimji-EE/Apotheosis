# Novel template: command guide

Compile `main.tex` with pdfLaTeX (Overleaf's default), XeLaTeX or LuaLaTeX. Run it twice
(three times after adding chapters) so the contents page and page numbers settle.

## Files
| File | What it is |
|---|---|
| `main.tex` | Book details, front matter, the list of chapters, back matter |
| `manuscript.sty` | The style. You don't need to edit it |
| `chapters/` | One `.tex` file per chapter. Add each one to `main.tex` with `\input{chapters/name}` |
| `illustrations/` | Images (JPG, PNG or PDF) and `paper-background.jpg` |

## Options
Write these in `main.tex` as `\usepackage[option, option]{manuscript}`.
| Option | Effect |
|---|---|
| *(none)* | 6 × 9 in trade book with the paper background |
| `pocket` | 5 × 8 in pocket size |
| `screen` | Links are coloured, for a PDF people read on screen |
| `nopaper` | Plain white pages |
| `nodropcaps` | No medieval initials. The first words are set in small capitals instead |
| `manuscript` | Double-spaced submission draft for agents and editors |

In `\documentclass[...]{memoir}`, `openany` starts chapters on the next page. Change it to `openright` to start every chapter on a right-hand page.

## Book details (in `main.tex`, before `\begin{document}`)
| Command | Example |
|---|---|
| `\booktitle[title-page line breaks]{Title}` | `\booktitle[The Drowned \\ Star]{The Drowned Star}` |
| `\shorttitle{...}` | Running head on right-hand pages |
| `\booksubtitle{...}` | `A Novel` |
| `\bookseries{...}` | `Book One of the Ash Cycle` |
| `\bookauthor[surname]{Full Name}` | The surname appears in the draft page header |
| `\bookpublisher{...}`, `\bookyear{...}` | |
| `\wordcount{...}`, `\authorcontact{...}` | Draft title page only |

## Front matter
| Command | Effect |
|---|---|
| `\halftitlepage` | Title alone on a page. `\halftitlepage[file]` shows a picture instead, centred at 30% of the page height. |
| `\alsobypage{Title One\\ Title Two}` | "Also by" page |
| `\fulltitlepage` | Title page |
| `\begin{logopage}{file}{disclaimers} ... \end{logopage}` | Small logo at the top with the disclaimers centred beneath it, and the copyright text left-aligned at the foot. Change the logo size with `\setlength{\mslogoheight}{0.2\paperheight}` |
| `\begin{copyrightpage} ... \end{copyrightpage}` | Small text at the foot of the page |
| `\dedication{...}` | Centred italic text. Left empty, it adds no page |
| `\epigraphpage{Quote}{--- Source}` | Book epigraph |
| `\tableofcontents*` | Index page: centred heading, entries in two columns |
| `\mapplate[Title]{file}` | Full-page map |

## Parts and chapters
| Command | Effect |
|---|---|
| `\partepigraph[Source]{Quote}` | Put it just before `\part`. Prints a quote on the part page |
| `\part{Title}` | "Part One" with the title on a page of its own |
| `\chapter{Title}` | "Chapter One" with the title in bold spaced capitals |
| `\chapter*{Prologue}` + `\addcontentsline{toc}{chapter}{Prologue}` | Unnumbered chapter (prologue, interlude, epilogue) |
| `\chapterepigraph[Source]{Quote}` | Short quote under the chapter title |
| `\scenehead{Place}{Date or time}` | Location line. Leave the second argument empty `{}` to skip it |
| `\chapterart{file}` | Small picture above the chapter title |

## In the text
| Command | Effect |
|---|---|
| `\dropcap{T}{he first} words...` | Medieval initial, three lines tall. The first paragraph must be at least three lines long |
| `\scenebreak` | Three small rings between scenes |
| `\leadin{The first words}` | Small capitals at the start of a new scene |
| `\tele{...}` | Telepathy or inner voice (italic) |
| `\runic{...}` | A word in an invented language (spaced small capitals) |
| `\begin{missive}[Heading] ... \end{missive}` | A framed letter or note. Use `\par` for a line break and `\hfill--- R.` for a signature |
| `\begin{prophecy} line \\ line \end{prophecy}` | Centred italic verse |
| `\display{...}` | Bold capitals with wide spacing, the same style as the headings |
| `\sanscaps{...}` | Small capitals with wide spacing, the same style as the labels |
| `\spacedcaps{...}`, `\allcaps{...}` | Small capitals, and all small capitals |

## Two columns
| Environment | Effect |
|---|---|
| `\begin{tcu} ... \end{tcu}` | Two columns in the top half of a new page. Normal text continues below |
| `\begin{tcl} ... \end{tcl}` | Two columns in the bottom half of the page. The next text starts on a new page |
| `\begin{tcf} ... \end{tcf}` | Two columns from a new page, running on as long as needed |

`tcu` and `tcl` have a fixed height of half a page. Text past that is cut off, with an "Overfull" warning.

## Pictures
| Command | Effect |
|---|---|
| `\plate[Caption]{file}` | Full-page picture on the next page |
| `\illustration[Caption]{file}` | Picture in the text at that point |
| `\mapplate[Title]{file}` | Full-page map |

Cover art (full-page title page): save the art as `illustrations/cover-art.png`, a cut-out with a transparent background, then run `python tools/make-cover-path.py` from the template folder. It traces the art's outline into `illustrations/cover-art-path.tex`. The art then fills the page, and the title-page text is white where it sits on the art and black where it sits on the paper. Delete both files for a text-only title page. For the other commands leave off the file extension.

## Tabletop (D&D) material
```latex
\begin{statblock}{Void Leech}{Large aberration, chaotic evil}
\statline{Armor Class}{14 (chitin)}
\statline{Hit Points}{68 (8d10 + 24)}
\abilities{16}{14}{16}{3}{12}{5}   % STR DEX CON INT WIS CHA; modifiers are worked out
\statline{Challenge}{4 (1,100 XP)}
\statrule                          % a dividing rule
\trait{Name.}{What it does.}
\actions                           % "Actions" heading
\trait{Bite.}{\textit{Melee Weapon Attack:} +5 to hit ...}
\legendary{Name}{Description.}       % name in the geometric monoline capitals, black bar, black text
\end{statblock}
```
| Command | Effect |
|---|---|
| `\begin{dramatispersonae}` `\factionhead{Group}` `\character{Name}{who they are}` | Cast list |
| `\begin{lexicon}` `\term{Word}{meaning}` | Glossary |

A stat block never splits across two pages. If it doesn't fit, it moves to the next page.

## Back matter (after `\backmatter`)
| Command | Effect |
|---|---|
| `\appendixsection{A}{Title}` | Appendix chapter, listed in the contents |
| `\backsection{Title}` | Acknowledgements, About the Author and similar sections |
| `\colophon{...}` | Small text at the foot of the last page |

## Changing the look
- **Ink colour:** the `msred` colour in `manuscript.sty` (dark ink by default).
- **Paper texture:** replace `illustrations/paper-background.jpg` with an image of the same name.
- **Height of the half-page columns:** `\setlength{\mshalfpage}{0.47\textheight}`.

## Landscape map page
`\landscapemap{map-landscape.jpg}` turns the page on its side and fills it edge to edge with your map (PDF, PNG or JPG, in `illustrations/`; give the file name with its extension). A 3:2 image fits exactly; any other shape is centred and trimmed. Put it where the epigraph would go (after the dedication).

## Geometric capitals
`\geomcaps{Text}` sets text in the thin monoline geometric capitals (drawn as vectors, original design: barless chevron A, arched N). The series line above the title and the legendary action names use it. Characters it has no glyph for (digits, punctuation) fall back to the heading face.

## Autocomplete / predictive text
- **VS Code (LaTeX Workshop) and TeXstudio:** copy `manuscript.cwl` into the completion folder. VS Code: set `"latex-workshop.intellisense.package.dirs"` to the folder holding it, or keep it next to `manuscript.sty` in the workspace. TeXstudio: Options > Configure > Completion > Add `manuscript.cwl`. Every command and environment in this guide then completes with argument placeholders.
- **Overleaf:** the editor suggests commands and environments it finds defined in the project; type `\leg` or `\begin{stat` and press Tab/Enter. (Overleaf ignores `.cwl` files.)

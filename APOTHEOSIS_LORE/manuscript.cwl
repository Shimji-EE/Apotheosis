# manuscript package (novel template)
# SPDX-License-Identifier: MIT, Copyright (c) 2026 Shimji
# Command completion for VS Code (LaTeX Workshop) and TeXstudio.
# Package options
#keyvals:\usepackage/manuscript#c
pocket
screen
nopaper
nodropcaps
manuscript
#endkeyvals
# Book details
\booktitle{title}#n
\booktitle[line-broken title]{title}#n
\shorttitle{title}#n
\booksubtitle{text}#n
\bookseries{text}#n
\bookauthor{name}#n
\bookauthor[surname]{name}#n
\bookpublisher{name}#n
\bookyear{year}#n
\wordcount{count}#n
\authorcontact{email}#n
\thebooktitle#n
\thebookauthor#n
# Front matter
\halftitlepage#n
\alsobypage{Title One\\ Title Two}#n
\fulltitlepage#n
\begin{copyrightpage}
\end{copyrightpage}
\dedication{text}#n
\epigraphpage{quote}{source}#n
\landscapemap{file}#n
\mapplate{file}#n
\mapplate[title]{file}#n
# Chapters and parts
\partepigraph{quote}#n
\partepigraph[source]{quote}#n
\chapterepigraph{quote}#n
\chapterepigraph[source]{quote}#n
\scenehead{place}{date line}#n
\scenebreak#n
\dropcap{letter}{first words}#n
\leadin{first words}#n
\chapterart{file}#n
# Styling
\display{text}#n
\allcaps{text}#n
\spacedcaps{text}#n
\sanscaps{text}#n
\geomcaps{text}#n
\tele{text}#n
\runic{text}#n
# In-world text
\begin{missive}
\begin{missive}[title]
\end{missive}
\begin{prophecy}
\end{prophecy}
# Tabletop
\begin{statblock}{name}{size type, alignment}
\end{statblock}
\statline{label}{value}#n
\abilities{STR}{DEX}{CON}{INT}{WIS}{CHA}#n
\statrule#n
\trait{name.}{text}#n
\actions#n
\legendary{name}{description}#n
\begin{dramatispersonae}
\end{dramatispersonae}
\factionhead{faction}#n
\character{name}{who they are}#n
\begin{lexicon}
\end{lexicon}
\term{word}{meaning}#n
# Illustrations
\plate{file}#n
\plate[caption]{file}#n
\illustration{file}#n
\illustration[caption]{file}#n
# Two-column areas
\begin{tcu}
\end{tcu}
\begin{tcl}
\end{tcl}
\begin{tcf}
\end{tcf}
# Back matter
\backsection{title}#n
\appendixsection{A}{title}#n
\colophon{text}#n

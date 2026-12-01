% Copyright (c) 2026 Carlo Pinciroli
%
% Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:
%
% The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.
%
% THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

\NeedsTeXFormat{LaTeX2e}[2020/10/01] % for \NewCommandCopy and \AddToHook
\ProvidesClass{nestpaper}[2026/12/01 NESTLab paper template]

\LoadClassWithOptions{article}

% Page layout
\RequirePackage[margin=1in]{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{balance}
% Math (amsmath must precede newtxmath)
\RequirePackage{amsmath}
\RequirePackage{amsthm} % must come after amsmath
\RequirePackage{mathtools}
% Fonts
\RequirePackage[T1]{fontenc}
\RequirePackage[lining]{ebgaramond}
\RequirePackage[ebgaramond,cmbraces]{newtxmath} % includes AMS symbols: no amssymb
\RequirePackage{bm}
\RequirePackage{dsfont}
\RequirePackage[scale=0.85,lining]{FiraMono}
\DeclareMathAlphabet{\mathtt}{T1}{FiraMono-TLF}{m}{n}
\RequirePackage{fontawesome5}
\RequirePackage{microtype} % Improve line breaking with small fonts
% Citations
\providecommand{\makeindex}{} % Needed by Emacs preview-latex to work
\RequirePackage{natbib}
\renewcommand{\bibfont}{\raggedright}
% Algorithms
\RequirePackage{algorithm}
\RequirePackage{algpseudocode}
% Colors, tables, and graphics
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage[skins,breakable]{tcolorbox} % add more with \tcbuselibrary
\RequirePackage{tikz}
\RequirePackage{booktabs}
\RequirePackage{subcaption}
% Title formatting
\RequirePackage{titling}
% Section and paragraph title formatting
\RequirePackage{titlesec}
% List environments
\RequirePackage[inline]{enumitem}
% Code listings
\RequirePackage{listings}
% For macros to handle spacing correctly
\RequirePackage{xspace}
% Conditional behavior (not used by the class any more; kept for documents
% that rely on \ifthenelse being available)
\RequirePackage{ifthen}
% Patching commands
\RequirePackage{xpatch}
% Links
\RequirePackage[colorlinks=true,allcolors=blue]{hyperref} % must be last
% Fix duplicate equation errors
\AtBeginDocument{\renewcommand{\theHequation}{\arabic{equation}.\the\inputlineno}}

%
% NEST Lab mention in the footer
%
% The version test sits inside the footer, so it runs on every page and
% \docversion works both in the preamble and after \begin{document}.
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[L]{NESTLab---\texttt{www.nestlab.net}}%
  \fancyfoot[C]{\ifx\@docversion\@empty\else\texttt{\@docversion}\fi}%
  \fancyfoot[R]{\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{.5pt}%
}
\AtBeginDocument{\pagestyle{plain}}

%
% If defined, display information above the title
%
\renewcommand{\maketitlehooka}{%
  \ifx\@submitted\@empty\else Submitted to \textit{\@submitted}\par\fi
  \ifx\@published\@empty\else Published at \textit{\@published}\par\fi
}
% Make the title large and bold
\pretitle{\begin{center}\LARGE\bfseries\boldmath}
\posttitle{\end{center}}

%
% Blind footnote: an unmarked footnote
%
\newcommand\blfootnote[1]{%
  \begingroup
  \renewcommand\thefootnote{}\footnote{#1}%
  \addtocounter{footnote}{-1}%
  \endgroup
}

%
% Redefine url and href with a nice symbol and no colored box.
% The new commands take no argument: the original \url and \href read the
% URL themselves, so characters such as % # _ ~ keep working.
% \oldurl and \oldhref give a link without the symbol.
%
\newcommand{\nest@linksymbol}{{\small\faIcon{external-link-alt}}\,}
\NewCommandCopy{\oldurl}{\url}
\renewcommand{\url}{\nest@linksymbol\oldurl}
\NewCommandCopy{\oldhref}{\href}
\renewcommand{\href}{\nest@linksymbol\oldhref}

%
% E-Mail address (no external-link symbol; \nolinkurl handles _ and the like)
%
\newcommand{\email}[1]{\oldhref{mailto:#1}{\nolinkurl{#1}}}

%
% List style
%
\setlist{leftmargin=*,nosep}
\setlist[description]{style=unboxed, leftmargin=0pt, font=\normalfont\itshape\textbullet\space}
% In-paragraph list: adds ": " before the list and "." after it, and joins
% items with "; " and "; and ". Note: loading paralist replaces this one.
\newlist{inparaenum}{enumerate*}{1}
\setlist[inparaenum]{label=\emph{\roman*)}, before=\unskip{: }, after=\unskip{.}, itemjoin={{; }}, itemjoin*={{; and }}}

%
% Basic listings style
%
\lstset{
  frame=single,
  basicstyle=\small\ttfamily, % FiraMono is already scaled to 0.85
  keywordstyle=\color{black}\bfseries,
  identifierstyle=\color{black},
  commentstyle=\color{black!55}\itshape
}

%
% Support bold fonts in section and titles
%
\titleformat*{\section}{\normalfont\Large\bfseries\boldmath\raggedright}
\titleformat*{\subsection}{\normalfont\large\bfseries\boldmath\raggedright}
\titleformat*{\subsubsection}{\normalfont\normalsize\bfseries\boldmath\raggedright}
% Add a . after the paragraph title
\titleformat{\paragraph}[runin]{\normalfont\normalsize\bfseries\boldmath}{\theparagraph}{1em}{}[.]

%
% Theorem-like environments
%
% Standard amsthm syntax, drawn in a shaded box:
%   \begin{theorem}[Optional name]\label{thm:x} ... \end{theorem}
% Assumptions have their own counter; the other environments share one.
% The environments are created at \begin{document}, and only if the document
% has not defined them already. So a preamble can define its own (e.g., one
% copied from a journal template). To box an environment of your own:
%   \tcolorboxenvironment{conjecture}{nest theorem}
%
\tcbset{nest theorem/.style={colback=black!5, frame empty, size=fbox, breakable}}
% #1 = amsthm style, #2 = environment, #3 = shared counter (or empty), #4 = name
\newcommand*{\nest@newtheorem}[4]{%
  \@ifundefined{#2}{%
    \theoremstyle{#1}%
    \ifx\relax#3\relax\newtheorem{#2}{#4}\else\newtheorem{#2}[#3]{#4}\fi
    \tcolorboxenvironment{#2}{nest theorem}%
  }{}%
}
\AddToHook{begindocument/before}{%
  \nest@newtheorem{plain}{theorem}{}{Theorem}%
  \nest@newtheorem{plain}{lemma}{theorem}{Lemma}%
  \nest@newtheorem{plain}{proposition}{theorem}{Proposition}%
  \nest@newtheorem{plain}{corollary}{theorem}{Corollary}%
  \nest@newtheorem{plain}{property}{theorem}{Property}%
  \nest@newtheorem{definition}{definition}{theorem}{Definition}%
  \nest@newtheorem{definition}{assumption}{}{Assumption}%
  \nest@newtheorem{remark}{remark}{theorem}{Remark}%
  \theoremstyle{plain}%
}

% Bold "Proof" label. Patching the environment (rather than \proofname)
% survives babel and also applies to \begin{proof}[Proof of ...].
\xpatchcmd{\proof}{\itshape}{\bfseries}{}%
  {\ClassWarningNoLine{nestpaper}{Could not make the proof label bold}}

%
% Some useful math definitions
%
\DeclareMathOperator*{\argmax}{arg\,max}
\DeclareMathOperator*{\argmin}{arg\,min}
\renewcommand{\vec}[1]{\ensuremath{\bm{#1}}}

% 
% The NESTLab colors
%
\definecolor{nestwhite}{HTML}{FEFEFF}
\definecolor{nestblack}{HTML}{000807}
\definecolor{nestgreen}{HTML}{A8C256}
\definecolor{nestblue} {HTML}{0073AA}
\definecolor{nestred}  {HTML}{AC2B37}
% Links in NESTLab blue
\hypersetup{allcolors=nestblue}

%
% Useful commands
%

% To include the ORCID number
\newcommand{\orcidID}[1]{\unskip$^{[#1]}$}

% To typeset ARGoS correctly
\newcommand{\argos}{ARGoS\xspace}

% The defaults below use \let rather than \newcommand: \newcommand makes
% \long macros, and \ifx would then never find them equal to \@empty.

% \docversion{Version information}
\let\@docversion\@empty
\newcommand{\docversion}[1]{\gdef\@docversion{#1}}

% \submitted{Conference or Journal Name}
\let\@submitted\@empty
\newcommand{\submitted}[1]{\gdef\@submitted{#1}}

% \published{Conference or Journal Name}
\let\@published\@empty
\newcommand{\published}[1]{\gdef\@published{#1}}

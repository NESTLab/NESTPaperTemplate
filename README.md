NEST Lab paper templates
========================

This repository contains the templates for NEST Lab-branded papers.

Latex Template
--------------

### Installation ###

Clone the repository into your personal texmf tree. To see where that
tree is on your system, run `kpsewhich -var-value TEXMFHOME`.

#### Linux ####

    $ mkdir -p ~/texmf/tex/latex/
    $ cd ~/texmf/tex/latex/
    $ git clone https://github.com/NESTLab/nestpaper.git

#### MacOSX ####

    $ mkdir -p ~/Library/texmf/tex/latex/
    $ cd ~/Library/texmf/tex/latex/
    $ git clone https://github.com/NESTLab/nestpaper.git

The class needs a LaTeX release from October 2020 or newer (TeX Live 2021
or newer).

### Usage ###

See `testpaper.tex` for an example of use.

    \documentclass[twocolumn]{nestpaper}

The class accepts the same options as the standard `article` class.

### Commands ###

| Command                  | Effect                                                          |
|--------------------------|-----------------------------------------------------------------|
| `\docversion{1.0 alpha}` | Shows the version in the center of the footer on every page.    |
| `\submitted{Venue}`      | Shows "Submitted to *Venue*" above the title.                   |
| `\published{Venue}`      | Shows "Published at *Venue*" above the title.                   |
| `\email{a@b.edu}`        | Typesets an e-mail address as a `mailto:` link.                 |
| `\blfootnote{Text}`      | Adds a footnote without a number or mark (e.g., for funding).   |
| `\orcidID{0000-...}`     | Adds an ORCID number after an author name.                      |
| `\argos`                 | Typesets ARGoS.                                                 |
| `\vec{x}`                | Bold vector (redefined to use `\bm`).                           |
| `\argmin`, `\argmax`     | Math operators with limits underneath in display math.          |

You can put `\docversion`, `\submitted`, and `\published` in the preamble
or after `\begin{document}`.

`\url` and `\href` add a small external-link symbol in front of the link.
Use `\oldurl` and `\oldhref` for a link without the symbol.

### Theorems ###

The class defines `theorem`, `lemma`, `proposition`, `corollary`,
`property`, `definition`, `assumption`, and `remark`. They use the standard
`amsthm` syntax and are drawn in a shaded box that can break across columns
and pages:

    \begin{theorem}[Optional name]\label{thm:main}
      ...
    \end{theorem}
    \begin{proof}
      ...
    \end{proof}

Assumptions have their own counter. All the other environments share one
counter (Theorem 1, Lemma 2, Definition 3, ...).

The class creates these environments at `\begin{document}`, and only those
that your preamble has not defined. So you can define your own versions
with `\newtheorem`, for example when you copy a preamble from a journal
template. To draw a new environment in the same box, add:

    \newtheorem{conjecture}[theorem]{Conjecture}
    \tcolorboxenvironment{conjecture}{nest theorem}

### Lists ###

All lists are compact. The `inparaenum` environment makes an in-paragraph
list. It adds ": " before the list, joins the items with "; " and "; and ",
and ends the list with ".":

    We study three things
    \begin{inparaenum}
    \item robots
    \item swarms
    \item simulators
    \end{inparaenum}

gives "We study three things: *i)* robots; *ii)* swarms; and *iii)*
simulators." Do not load the `paralist` package: it replaces this
environment with its own.

### Colors ###

The NEST Lab colors are available as `nestwhite`, `nestblack`,
`nestgreen`, `nestblue`, and `nestred`. Links use `nestblue`.

### TikZ robots ###

`robots.tex` defines two TikZ pics, `ground robot left` and
`ground robot right`. Load them with `\input{robots}`. See `testpaper.tex`
for an example.

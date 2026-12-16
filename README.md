# Rutgers SGS Thesis and Dissertation Template

[![Open in Overleaf](https://img.shields.io/badge/Open%20in-Overleaf-47A141?logo=overleaf&logoColor=white)](https://www.overleaf.com/docs?snip_uri=https://github.com/vailankanni/rutgers-sgs-thesis-template/archive/refs/heads/main.zip)

A LaTeX template for PhD dissertations and master's theses at Rutgers
University–New Brunswick, written to the formatting requirements of the
[School of Graduate Studies](https://grad.rutgers.edu/academics/graduation/electronic-thesis-and-dissertation-style-guide).

Rutgers publishes no official LaTeX template. The School of Graduate Studies
provides a style guide and a set of sample PDFs, both written for students
working in Microsoft Word. Several unofficial LaTeX templates circulate, but
the most widely used ones were built against a 2020 version of the guide, and
some still carry the old "Graduate School–New Brunswick" wording or include a
curriculum vitae, which the current guide prohibits. This template is written
directly from the guide as it stands, and each formatting decision in
`rudiss.cls` is annotated with the rule it implements, so that it can be
checked against future revisions rather than quietly going out of date.

## Getting started

Most people will want to work in Overleaf, and the quickest way in is the
**Open in Overleaf** button above, which builds a project from this repository
without anything being downloaded first. Rutgers holds an institutional
Overleaf license, so sign in through **Log in with institution** using your
NetID to get the licensed features.

If you would rather upload the files yourself, use the green **Code** button to
download a ZIP and then choose **New Project → Upload Project** in Overleaf.
Note that GitHub wraps the contents in a folder named
`rutgers-sgs-thesis-template-main`, and Overleaf compiles more reliably when
the files sit at the root of the project, so drag them out of that folder and
check under **Menu → Main document** that `dissertation.tex` is the file being
compiled.

However you get there, open `dissertation.tex` and fill in the metadata block
at the top — title, name, program, advisor, and degree date — then write your
chapters in the `chapters/` folder.

If you would rather work locally and already have a TeX distribution
installed, clone the repository and compile it with `latexmk`:

```bash
git clone https://github.com/vailankanni/rutgers-sgs-thesis-template.git
cd rutgers-sgs-thesis-template
latexmk -pdf dissertation.tex
```

Either way, the file you compile is `dissertation.tex`. Everything else is
pulled in from there, so you should rarely need to touch `rudiss.cls` unless
you are changing the formatting itself.

## Dissertations and theses

The class covers both degrees. A PhD dissertation is the default; a master's
thesis is selected with a class option:

```latex
\documentclass{rudiss}            % PhD dissertation
\documentclass[masters]{rudiss}   % master's thesis
```

The option adjusts the wording on the title page, the degree name, the
heading on the abstract, and the default number of signature lines. If your
degree is not the default for either option, set it explicitly with
`\degreename{Master of Engineering}`.

## What the template takes care of

The requirements that are easiest to get wrong are the ones involving
pagination, and these are handled automatically. The copyright page is
unnumbered and uncounted, the title page is counted as page i without showing
a number, and the abstract therefore begins at ii. Preliminary pages carry
lowercase Roman numerals centered half an inch from the bottom; the body
switches to Arabic numerals in the upper right corner, one inch from the right
edge and half an inch from the top, beginning at 1 and running through the
bibliography and appendices. Chapter-opening pages are included in that rule,
which standard LaTeX does not do by default — it places the number at the
bottom of the page, and this is the single most common reason a LaTeX
dissertation is returned for reformatting.

Margins are one inch on all sides, the text is double spaced at 12 point, and
footnotes, block quotations, the bibliography, and the dedication are single
spaced as the guide requires. There is no running header and no curriculum
vitae, both of which the guide prohibits.

The title page reproduces the wording the guide prescribes, line by line, and
leaves the signature lines blank, since the uploaded PDF must be unsigned and
the signed copy is emailed separately. The abstract carries the header block
shown in the sample ETD.

Two commands exist for work drawn from published papers. `\previouspublications{}`
goes in the acknowledgements and holds the citation and contribution statement
that the guide requires without exception for prior *and pending* publications,
so a manuscript under review still has to be acknowledged.
`\chapterprovenance{}` prints the publisher's credit line at the head of a
reprinted chapter.

## Accessibility

The School of Graduate Studies requires that electronic dissertations comply
with Title II ADA accessibility standards, effective 26 April 2027. No other
Rutgers LaTeX template produces tagged PDFs, and adding tags to a finished
document is considerably harder than writing with them enabled from the start,
so this template is set up for it.

To produce an accessible build, uncomment the `\DocumentMetadata` block at the
top of `dissertation.tex` and compile with LuaLaTeX on TeX Live 2025 or newer,
which Overleaf provides:

```bash
latexmk -lualatex dissertation.tex
```

Supply alternative text for every figure using
`\includegraphics[alt={...}]{...}`. The configuration follows the
[instructions Rutgers SAS IT publishes for producing tagged PDFs from LaTeX](https://sas-it.rutgers.edu/how-to-guides/guide/70-desktop-system-support/160-desktop-software/1269-instructions-to-create-a-tagged-pdf-from-a-latex-file).

## Repository contents

```
rudiss.cls              the document class, with each rule annotated
dissertation.tex        the file you compile; metadata goes at the top
frontmatter/            abstract, dedication, acknowledgements
chapters/               one file per chapter
appendices/             appendices, which SGS places after the bibliography
figures/                vector PDFs, or raster images at 300 dpi or higher
bib/references.bib      the bibliography
docs/                   dated snapshots of the SGS style guide
CHECKLIST.md            a list to work through before submitting
```

## Before you submit

Work through [`CHECKLIST.md`](CHECKLIST.md), which lists the requirements the
School of Graduate Studies checks during its formatting review. A
dissertation is not approved until it complies.

Three questions are worth putting to SGS in writing before you rely on this
template, because the guide is written for Word users and does not address
them: whether per-chapter reference lists are acceptable for chapters drawn
from published papers, whether a list of abbreviations may follow the list of
figures, and whether a LuaLaTeX-tagged PDF that passes Acrobat's accessibility
checker satisfies their review. They can be reached at sgshelp@grad.rutgers.edu.

## Known inconsistencies

The style guide and the sample ETD that SGS distributes do not entirely agree.
The guide requires ACKNOWLEDGEMENTS in capitals while the sample sets it in
title case, and the September 2025 sample misspells the abstract heading. This
template follows the guide rather than the sample in both cases. The guide
also places the optional copyright page *before* the title page, which is
unusual but is what it specifies.

Requirements change. Save a dated copy of the style guide into `docs/` each
semester; the older templates went out of date precisely because nobody did.

## Citing and contributing

If this saved you time, a star helps other students find it. A
[`CITATION.cff`](CITATION.cff) file is included, from which GitHub generates a
"Cite this repository" button.

If you find a rule this template gets wrong, or if SGS flags something during
your own formatting review, please open an issue and describe what they asked
for. That feedback is the only way a template like this stays current.

## License

Released under the MIT License. You are free to use, modify, and redistribute
it; please keep the header comment in `rudiss.cls`.

%% rudiss.cls -- Rutgers University-New Brunswick dissertation class
%%
%% Copyright (c) 2026 Vailankanni L. Rodrigues
%% Released under the MIT License. See LICENSE.
%% https://github.com/vailankanni/rutgers-sgs-thesis-template
%%
%% If you use this template, please keep this header and consider citing it
%% (see CITATION.cff).
%% School of Graduate Studies (SGS) electronic thesis and dissertation format.
%%
%% Written against the SGS style guide and the 2025-09 sample ETD:
%%   https://grad.rutgers.edu/academics/graduation/electronic-thesis-and-dissertation-style-guide
%% A dated snapshot of the guide lives in docs/.
%%
%% Every formatting decision below is annotated with the rule it implements,
%% so the class can be re-checked when SGS updates the guide.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{rudiss}[2026/12/15 Rutgers SGS dissertation]

%% Class options:
%%   phd      (default)  PhD dissertation
%%   masters             master's thesis
%% SGS covers both; the wording on the title page and abstract differs.
\newif\if@rudiss@masters \@rudiss@mastersfalse
\DeclareOption{masters}{\@rudiss@masterstrue}
\DeclareOption{phd}{\@rudiss@mastersfalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions\relax

%% Words that change between the two
\newcommand{\rudiss@worktype}{dissertation}
\newcommand{\rudiss@Worktype}{Dissertation}
\newcommand{\rudiss@degree}{Doctor of Philosophy}
\newcommand{\rudiss@directorlabel}{Dissertation Director}
\if@rudiss@masters
  \renewcommand{\rudiss@worktype}{thesis}
  \renewcommand{\rudiss@Worktype}{Thesis}
  \renewcommand{\rudiss@degree}{Master of Science}
  \renewcommand{\rudiss@directorlabel}{Thesis Director}
  \def\rudiss@committee{2}
\fi

%% SGS: "one typeface throughout ... (10-12 points)". 12pt for safety.
\LoadClass[12pt,letterpaper,oneside]{report}

\RequirePackage{geometry}
\RequirePackage{setspace}
\RequirePackage{fancyhdr}
\RequirePackage{tocloft}
\RequirePackage{graphicx}
\RequirePackage{etoolbox}
\RequirePackage[hidelinks]{hyperref}

% =====================================================================
% Margins and page-number placement
% ---------------------------------------------------------------------
% SGS: "All margins must be 1 inch."
% SGS body pages: Arabic numeral in the upper-right corner, "exactly 1 inch
%   from the right-hand edge of the page and 1/2 inch from the top."
%   Right margin of 1in puts the number's right edge at 1in automatically.
%   headheight + headsep = 36pt places the header baseline 0.5in from the
%   paper edge. Verify against a ruler on the first build.
% SGS front matter: lowercase Roman numerals "centered 1/2 inch from the
%   bottom" -> footskip = 1in (bottom margin) - 0.5in = 36pt.
% =====================================================================
\geometry{
  letterpaper,
  left=1in, right=1in, top=1in, bottom=1in,
  headheight=15pt,
  headsep=21pt,
  footskip=36pt
}

%% SGS: "Do not include a running header."  Page number only.
\fancypagestyle{rudiss@body}{%
  \fancyhf{}%
  \fancyhead[R]{\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\fancypagestyle{rudiss@front}{%
  \fancyhf{}%
  \fancyfoot[C]{\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

%% LaTeX puts chapter-opening pages in the "plain" style, which centres the
%% number at the foot. SGS wants upper-right on EVERY body page, so "plain"
%% is redefined to match the body style once \mainmatter starts.
\newcommand{\rudiss@useplainbody}{%
  \fancypagestyle{plain}{%
    \fancyhf{}%
    \fancyhead[R]{\thepage}%
    \renewcommand{\headrulewidth}{0pt}%
    \renewcommand{\footrulewidth}{0pt}%
  }%
}
\newcommand{\rudiss@useplainfront}{%
  \fancypagestyle{plain}{%
    \fancyhf{}%
    \fancyfoot[C]{\thepage}%
    \renewcommand{\headrulewidth}{0pt}%
    \renewcommand{\footrulewidth}{0pt}%
  }%
}

%% SGS: double-space the text; single-space notes, references, dedication.
\doublespacing
\AtBeginEnvironment{thebibliography}{\singlespacing}
\AtBeginEnvironment{quote}{\singlespacing}
\AtBeginEnvironment{quotation}{\singlespacing}
\let\rudiss@oldfootnote\footnote
\renewcommand{\footnote}[1]{\rudiss@oldfootnote{\singlespacing #1}}

% =====================================================================
% Metadata
% =====================================================================
\def\rudiss@title{}        \renewcommand{\title}[1]{\def\rudiss@title{#1}}
\def\rudiss@author{}       \renewcommand{\author}[1]{\def\rudiss@author{#1}}
\def\rudiss@program{}      \newcommand{\program}[1]{\def\rudiss@program{#1}}
\def\rudiss@director{}     \newcommand{\director}[1]{\def\rudiss@director{#1}}
\def\rudiss@degreemonth{}  \newcommand{\degreemonth}[1]{\def\rudiss@degreemonth{#1}}
\def\rudiss@degreeyear{}   \newcommand{\degreeyear}[1]{\def\rudiss@degreeyear{#1}}
\def\rudiss@committee{4}   \newcommand{\committeesize}[1]{\def\rudiss@committee{#1}}
%% Override if your degree is not the default for the class option,
%% e.g. \degreename{Master of Engineering}
\newcommand{\degreename}[1]{\renewcommand{\rudiss@degree}{#1}}

% =====================================================================
% Copyright page  (SGS: optional, unnumbered, placed BEFORE the title page)
% =====================================================================
\newcommand{\makecopyrightpage}{%
  \setcounter{page}{0}%  keeps the hyperref anchor distinct from the title page
  \thispagestyle{empty}%
  \null\vfill
  \begin{center}
    \singlespacing\bfseries
    \copyright\ \rudiss@degreeyear\\[2ex]
    \rudiss@author\\[2ex]
    ALL RIGHTS RESERVED
  \end{center}
  \vfill\null
  \clearpage
  %% SGS: the copyright page is unnumbered and not counted. The title page
  %% is page i, so reset here in case a copyright page was printed.
  \setcounter{page}{1}
}

% =====================================================================
% Title page  (SGS prescribes this wording line by line)
% The uploaded PDF must carry BLANK signature lines; only the signed copy
% is emailed to SGS separately.
% =====================================================================
\newcommand{\rudiss@sigline}{%
  \noindent\rule{3in}{0.5pt}\\[1.5ex]
}
\newcommand{\makerutgerstitlepage}{%
  \thispagestyle{empty}%
  \begin{center}
    \doublespacing
    \textbf{\MakeUppercase{\rudiss@title}}\\[2ex]
    By\\[2ex]
    \textbf{\MakeUppercase{\rudiss@author}}\\[2ex]
    A \rudiss@worktype\ submitted to the\\
    School of Graduate Studies\\
    Rutgers, The State University of New Jersey\\
    In partial fulfillment of the requirements\\
    For the degree of\\
    \rudiss@degree\\
    Graduate Program in \rudiss@program\\
    Written under the direction of\\
    \rudiss@director\\
    And approved by\\[3ex]
  \end{center}
  \begin{flushleft}
    \singlespacing
    \newcount\rudiss@i \rudiss@i=0
    \loop\ifnum\rudiss@i<\rudiss@committee
      \rudiss@sigline
      \advance\rudiss@i by 1
    \repeat
  \end{flushleft}
  \begin{center}
    \doublespacing
    New Brunswick, New Jersey\\
    \rudiss@degreemonth\ \rudiss@degreeyear
  \end{center}
  \clearpage
  %% SGS: the title page is unnumbered but counted as i, so the abstract
  %% that follows is ii. No explicit counter change needed.
}

% =====================================================================
% Abstract  (layout taken from the SGS sample ETD)
% Note: the 2025-09 sample misspells the heading as "ABSRACT" -- spelled
% correctly here deliberately.
% =====================================================================
\newenvironment{sgsabstract}{%
  \pagestyle{rudiss@front}\thispagestyle{rudiss@front}%
  \addcontentsline{toc}{chapter}{Abstract}%
  \begin{center}
    \textbf{ABSTRACT OF THE \MakeUppercase{\rudiss@Worktype}}\\[2ex]
    \rudiss@title\\[2ex]
    by \MakeUppercase{\rudiss@author}\\[2ex]
    \rudiss@directorlabel:\\
    \rudiss@director
  \end{center}
  \vspace{2ex}
  \doublespacing
}{\clearpage}

% =====================================================================
% Front-matter headings
% SGS requires ACKNOWLEDGEMENTS in all capitals, centred at the top margin.
% =====================================================================
\newcommand{\frontmatterheading}{\@ifstar\rudiss@fmh@nostar\rudiss@fmh@star}
\newcommand{\rudiss@fmh@star}[1]{%
  \clearpage
  \addcontentsline{toc}{chapter}{#1}%
  \begin{center}\textbf{\MakeUppercase{#1}}\end{center}
  \vspace{2ex}
}
\newcommand{\rudiss@fmh@nostar}[1]{%
  \clearpage
  \begin{center}\textbf{\MakeUppercase{#1}}\end{center}
  \vspace{2ex}
}

%% SGS: "Dedication: single-spaced, centered both vertically and
%% horizontally, with no heading."
\newenvironment{dedication}{%
  \clearpage\thispagestyle{rudiss@front}%
  \addcontentsline{toc}{chapter}{Dedication}%
  \null\vfill\begin{center}\singlespacing\bfseries
}{%
  \end{center}\vfill\null\clearpage
}

% =====================================================================
% Previous publications
% SGS: "Without exception, previous and pending publications must be
% acknowledged," with citations and a statement of the author's contribution.
% Goes in the acknowledgements (or at the start of each chapter).
% =====================================================================
\newcommand{\previouspublications}[1]{%
  \par\vspace{2ex}
  {\singlespacing #1\par}
  \vspace{2ex}
}

%% ACS credit line for a chapter reproduced from a paper. Put at the top of
%% the chapter. ACS permits reuse of your own work in a dissertation provided
%% the credit line and, for electronic dissemination, an Articles on Request
%% link are included.
\newcommand{\chapterprovenance}[1]{%
  \par\noindent{\singlespacing\small #1\par}\vspace{2ex}
}

% =====================================================================
% Front / main / back matter switches
% =====================================================================
\newcommand{\frontmatter}{%
  \pagenumbering{roman}%
  \rudiss@useplainfront
  \pagestyle{rudiss@front}%
}
\newcommand{\mainmatter}{%
  \clearpage
  \pagenumbering{arabic}%
  \setcounter{page}{1}%
  \rudiss@useplainbody
  \pagestyle{rudiss@body}%
}
%% SGS: appendices follow the bibliography and keep the same numbering.
\newcommand{\backmatter}{\clearpage}

%% Contents lists. SGS asks that the table of contents list all paginated
%% preliminary and concluding sections.
\newcommand{\maketoc}{%
  \frontmatterheading*{Table of Contents}%
  \vspace{-4ex}\begin{singlespace}\@starttoc{toc}\end{singlespace}}
\newcommand{\makelot}{%
  \frontmatterheading{List of Tables}%
  \vspace{-4ex}\begin{singlespace}\@starttoc{lot}\end{singlespace}}
\newcommand{\makelof}{%
  \frontmatterheading{List of Figures}%
  \vspace{-4ex}\begin{singlespace}\@starttoc{lof}\end{singlespace}}

\endinput

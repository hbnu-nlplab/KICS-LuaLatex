\ProvidesClass{kics}[25/12/30 v2 in CE HBNU]

% =====================================================
% Internal switches & class options
% =====================================================
\makeatletter
\newif\if@preprint

\DeclareOption{onecolumn}{\OptionNotUsed}
\DeclareOption{preprint}{\@preprinttrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\makeatother


% =====================================================
% Base class
% =====================================================
\LoadClass[9pt,a4paper,twocolumn]{extarticle}

% -----------------------------------------------------
% Two-column spacing
% -----------------------------------------------------
\setlength{\columnsep}{5mm}

% =====================================================
% Page layout
% =====================================================
\RequirePackage[
  top=2.5cm,
  left=1.5cm,
  right=1.5cm,
  bottom=1.5cm
]{geometry}


% =====================================================
% Fonts & Korean (LuaLaTeX + kotex)
% =====================================================
\RequirePackage{fontspec}
\RequirePackage{kotex}

% -----------------------------------------------------
% Korean names for floats
% -----------------------------------------------------
\renewcommand{\figurename}{그림}
\renewcommand{\tablename}{표}

% English font (Times family)
\setmainfont{Times New Roman}

% Korean font: width 90% (HWP 장평 90% 대응)
\setmainhangulfont[
  Scale=0.95
]{NanumMyeongjo}

% Korean spacing (adjusted for width scaling)
\makeatletter
\@ifundefined{SetHangulspace}{%
  % fallback: do nothing (or you can add warning)
}{%
  \SetHangulspace{1.15}{1.1}%
}
\makeatother

% =====================================================
% Body font size & line spacing (HWP: 9pt, 160%)
% =====================================================
\makeatletter
\renewcommand\normalsize{%
  \@setfontsize\normalsize{9.5pt}{14.4pt}%
}
\makeatother


% =====================================================
% Paragraph & spacing
% =====================================================
\RequirePackage{indentfirst}
\setlength{\parindent}{1em}
\setlength{\parskip}{0pt}


% =====================================================
% Bibliography
% =====================================================
\RequirePackage[numbers]{natbib}
\setlength{\bibsep}{1pt}
% \AtBeginEnvironment{thebibliography}{\small}


% =====================================================
% Footnotes
% =====================================================
\RequirePackage[hang,flushmargin]{footmisc}


% =====================================================
% Section formatting
% =====================================================
\RequirePackage{titlesec}

\titleformat{\section}
  {\fontsize{9}{9}\bfseries}
  {\thesection.}
  {0.5em}
  {}

\titleformat{\subsection}
  {\fontsize{9}{9}\bfseries}
  {\thesubsection.}
  {0.5em}
  {}

% 섹션 위 여백 (한 줄)
\titlespacing*{\section}{0pt}{1\baselineskip}{.5ex}
\titlespacing*{\subsection}{0pt}{1ex}{.5ex}


% =====================================================
% Page style
% =====================================================
\pagestyle{empty}


% =====================================================
% Title-related macros
% =====================================================
\makeatletter
\def\engtitle#1{\gdef\@engtitle{#1}}
\def\engauthor#1{\gdef\@engauthor{#1}}
\def\abstract#1{\gdef\@abstract{#1}}
\makeatother


% =====================================================
% Title block
% =====================================================
\makeatletter
\renewcommand{\maketitle}{
  \twocolumn[
  \begin{center}
    \vspace{-2mm}

    {\fontsize{13}{15.6}\bfseries\selectfont \@title \par}
    % \vspace{2mm}

    \if@preprint
      \vspace{40pt}
    \else
      {\fontsize{11}{19.8}\selectfont \@author}
    \fi
    \par
    \vspace{2mm}
    {\fontsize{13}{15.6}\bfseries\selectfont \@engtitle \par}
    \vspace{2mm}

    \if@preprint
      \vspace{26pt}
    \else
      {\fontsize{11}{19.8}\selectfont \@engauthor}
    \fi

    \vspace{7mm}
    {\fontsize{11}{13.2} 요\ 약 \par}
    \vspace{7mm}

    \parbox{15.8cm}{
      \fontsize{9}{11.7}\selectfont \@abstract
    }

  \end{center}
  \vspace{12mm}
  ]
}
\makeatother


% =====================================================
% Section number format
% =====================================================
\makeatletter
\def\@seccntformat#1{%
  \csname the#1\endcsname.\quad
}
\makeatother

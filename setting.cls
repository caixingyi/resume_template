%%%% 参考了https://www.wondercv.com/的模板
\ProvidesClass{setting}
\LoadClass[11pt]{article}

% disable indent globally
\setlength{\parindent}{0pt}
\hfuzz=5pt


% disable indent globally
\setlength{\parindent}{0pt}

% use hyperlink for email and url
\usepackage{hyperref}
\usepackage{url}
\hypersetup{
    colorlinks=true,
    linkcolor=cyan,
    urlcolor=cyan,
    citecolor=cyan,
}

\urlstyle{tt}

%%%% 利用tikz来定位照片和学校Logo
\usepackage{graphicx}
\usepackage{tikz}
\usetikzlibrary{calc}

% some general improvements, defines the XeTeX logo
\RequirePackage{xltxtra}
% use xifthen
\RequirePackage{xifthen}
% use fontawesome
\defaultfontfeatures[FontAwesome]{
  Path = Font/,
  Extension = .otf,
}
\RequirePackage{fontawesome}
\DeclareFontShape{TU}{FontAwesome(0)}{b}{n}{<->ssub*FontAwesome(0)/m/n}{}
% use xcolor for customizing color
\RequirePackage{xcolor}

\RequirePackage[super]{nth}
%%%% IC Blue
\definecolor{ICBlue}{RGB}{0,62,116}

%%% \widthof[]{} 用于特殊对齐
\usepackage{calc}


% loading fonts
\usepackage{fontspec}
\usepackage{xeCJK}
\CJKsetecglue{} %% 取消中文与数字之间间隙

% Main document font
\setmainfont[
    Path = Font/,
  Extension = .otf ,
  BoldFont = HelveticaNeueLTPro-Md.otf ,
]{HelveticaNeueLTPro-Roman.otf}

\setCJKmainfont[
Path = Font/,
  Extension = .ttf ,
BoldFont=Pro_GB18030DemiBold.ttf,
]{Pro_GB18030.ttf}


\usepackage{relsize}
\usepackage{xspace}

\usepackage[
	a4paper,
	left=1.2cm,
	right=1.2cm,
	top=0.8cm,
	bottom=1cm,
	nohead
]{geometry}
\renewcommand{\baselinestretch}{1.2} %定义行间距1.2

\usepackage{titlesec}
\usepackage{enumitem}
\setlist{noitemsep} % removes spacing from items but leaves space around the whole list
% \setlist{nosep} % removes all vertical spacing within and around the list
\setlist[itemize]{topsep=0pt, partopsep=0pt, leftmargin=*}
\setlist[enumerate]{topsep=0pt, partopsep=0pt, leftmargin=*}

\titleformat{\section}         % Customise the \section command 
  {\large\bfseries\raggedright} % Make the \section headers large (\Large),
                               % small capitals (\scshape) and left aligned (\raggedright)
  {}{0em}                      % Can be used to give a prefix to all sections, like 'Section ...'
  {}                           % Can be used to insert code before the heading
  [{\color{ICBlue}\titlerule}]                 % Inserts a horizontal line after the heading
\titlespacing*{\section}{0cm}{*1.6}{*1.2}

\titleformat{\subsection}
  {\large\raggedright}
  {}{0em}
  {}
\titlespacing*{\subsection}{0cm}{*1}{*0.5}

\newcommand{\logosection}[2]{%
    \section{\texorpdfstring{\makebox[\widthof{\faGraduationCap}][c]{\normalfont\color{ICBlue}#1}\  #2}{#2}}
}


\newcommand{\dateRange}[2]{
    {#1 -- \makebox[\widthof{#1}][s]{#2}}
}


\newcommand{\datedline}[2]{%
  {\par #1 \hfill #2 \par}%
}


\newcommand{\name}[1]{
  \centerline{\Large\mdseries{#1}}
  \vspace{1.2ex}
}

\newcommand{\templateLogoPlaceholder}{%
  \begin{tikzpicture}[x=1cm,y=1cm]
    \draw[color=ICBlue, line width=0.5pt, rounded corners=0.05cm] (0,0) rectangle (1.75,1.75);
    \node[color=ICBlue, font=\scriptsize\bfseries, align=center] at (0.875,1.02) {LOGO};
    \node[color=ICBlue, font=\tiny, align=center] at (0.875,0.68) {替换为\\单位标识};
  \end{tikzpicture}%
}

\newcommand{\templatePhotoPlaceholder}{%
  \begin{tikzpicture}[x=1cm,y=1cm]
    \draw[color=ICBlue, line width=0.5pt, rounded corners=0.05cm] (0,0) rectangle (2.0,2.8);
    \node[color=ICBlue, font=\Large] at (1.0,1.65) {\faUser};
    \node[color=ICBlue, font=\scriptsize\bfseries, align=center] at (1.0,0.98) {证件照};
    \node[color=ICBlue, font=\tiny, align=center] at (1.0,0.58) {替换为\\个人照片};
  \end{tikzpicture}%
}

\newcommand{\templateLogo}[1]{%
  \IfFileExists{#1}{\includegraphics[width=1.75cm]{#1}}{\templateLogoPlaceholder}%
}

\newcommand{\templatePhoto}[1]{%
  \IfFileExists{#1}{\includegraphics[width=2.0cm,height=2.8cm,keepaspectratio]{#1}}{\templatePhotoPlaceholder}%
}

\newcommand{\nameWithImages}[3]{
  \makebox[0pt][l]{%
    \begin{tikzpicture}[remember picture, overlay]
      \node[anchor=north west, inner sep=0pt] at ($(current page.north west)+(1.2cm,-0.55cm)$)
        {\templateLogo{#3}};
      \node[anchor=north east, inner sep=0pt] at ($(current page.north east)+(-1.2cm,-0.65cm)$)
        {\templatePhoto{#2}};
    \end{tikzpicture}%
  }
  \centerline{\Large\mdseries{#1}}
  \vspace{1.0ex}
}

\newcommand{\nameWithPhoto}[2]{
  \nameWithImages{#1}{#2}{tju-logo.png}
}


\newcommand{\contactInfo}[3]{
    \centerline{
        \normalsize{
            \faPhone\ {#1} \quad 
            \faEnvelopeO\ \href{mailto:{#2}}{#2} \quad 
            \faHome\  \href{#3}{#3}
        }
    }
    \vspace{0.7ex}
}

\newcommand{\basicContactInfo}[2]{
    \centerline{
        \normalsize{
            \faPhone\ {#1} \quad 
            \faEnvelopeO\ \href{mailto:{#2}}{#2}
        }
    }
    \vspace{0.7ex}
}

\newcommand{\contactInfoWithLocation}[3]{
    \centerline{
        \normalsize{
            \faPhone\ {#1} \hspace{1.4em}
            \faEnvelopeO\ \href{mailto:{#2}}{#2} \hspace{1.4em}
            \faMapMarker\ {#3}
        }
    }
    \vspace{0.7ex}
}

\newcommand{\role}[2]{
  {\par \textit{#1} ~ #2 \par}
  \vspace{0.5ex}
}

\newcommand{\biInfo}[2]{
    {#1 \quad #2}
}

\newcommand{\tripleInfo}[3]{
    {#1 \quad #2 \quad #3}
}

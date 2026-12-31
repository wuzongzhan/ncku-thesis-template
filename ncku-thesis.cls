%% ncku-thesis.cls
%% 國立成功大學博碩士學位論文 XeLaTeX 文件類別（非官方）
%% Unofficial XeLaTeX class for NCKU theses and dissertations.
%%
%% 依據：國立成功大學博碩士學位論文格式規範（110年1月6日 109學年度第2次教務會議修正）
%%       https://www.cc.ncku.edu.tw/rule/content.php?sn=684
%% 格式規範沒有規定的項目（內文字型、字級、行距、頁碼樣式），本類別採常見做法，
%% 送印前請向所屬學程辦公室確認。
%%
%% 選項 Options:
%%   english (預設) / chinese  論文主要撰寫語言。博士論文校方原則為英文撰寫。
%%                             chinese 會自動要求英文延伸摘要（800–1200字）。
%%   doctor (預設) / master    學位別
%%   draft                     顯示版面框線，方便檢查邊界
%%
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ncku-thesis}[2026/12/28 v0.1 Unofficial NCKU thesis class]

\newif\ifncku@chinese  \ncku@chinesefalse
\newif\ifncku@doctor   \ncku@doctortrue
\newif\ifncku@showframe \ncku@showframefalse
\DeclareOption{english}{\ncku@chinesefalse}
\DeclareOption{chinese}{\ncku@chinesetrue}
\DeclareOption{doctor}{\ncku@doctortrue}
\DeclareOption{master}{\ncku@doctorfalse}
\DeclareOption{draft}{\ncku@showframetrue\PassOptionsToClass{draft}{report}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions\relax

\LoadClass[12pt,a4paper,oneside,openany]{report}

%% ------------------------------------------------------------------
%% 版面：格式規範第二、六點
%% 內頁：上 23 mm、下 35 mm（含頁碼）、左 30 mm、右 25 mm
%% 頁碼放在下邊界 35 mm 之內（footskip 15 mm，頁碼基線距紙張底邊約 20 mm）
%% ------------------------------------------------------------------
\RequirePackage[a4paper,top=23mm,bottom=35mm,left=30mm,right=25mm,
  footskip=15mm,headheight=0pt,headsep=0pt]{geometry}
\ifncku@showframe\RequirePackage{showframe}\fi

%% ------------------------------------------------------------------
%% 字型
%% 英文：有 Times New Roman 就用，否則用開源的 TeX Gyre Termes（Times 字形）
%% 中文：有標楷體（DFKai-SB / BiauKai）就用，否則用開源的 AR PL UKai TW（文鼎楷體）
%% 換字型只要改下面幾行，或在 main.tex 用 \setCJKmainfont 覆寫。
%% ------------------------------------------------------------------
\RequirePackage{fontspec}
\RequirePackage[AutoFakeBold=2.5,AutoFakeSlant=0.2]{xeCJK}
\IfFontExistsTF{Times New Roman}
  {\setmainfont{Times New Roman}}
  {\setmainfont{TeX Gyre Termes}}
\IfFontExistsTF{DFKai-SB}
  {\setCJKmainfont{DFKai-SB}}
  {\IfFontExistsTF{BiauKai}
    {\setCJKmainfont{BiauKai}}
    {\IfFontExistsTF{TW-Kai}
      {\setCJKmainfont{TW-Kai}}
      {\setCJKmainfont{AR PL UKai TW}}}}
\setCJKsansfont{Noto Sans CJK TC}
\setCJKmonofont{Noto Sans Mono CJK TC}
\xeCJKsetup{CJKecglue={\hskip 0.15em plus 0.05em minus 0.05em}}

%% 行距：校方未規定，採 1.5 倍行距（常見做法）
\RequirePackage{setspace}
\setstretch{1.5}

\RequirePackage{indentfirst}
\setlength{\parindent}{2em}

%% ------------------------------------------------------------------
%% 常用套件
%% ------------------------------------------------------------------
\RequirePackage{amsmath,amsthm}
\RequirePackage{unicode-math}
\setmathfont{TeX Gyre Termes Math}
\RequirePackage{graphicx}
\RequirePackage{booktabs,array,multirow,longtable}
\RequirePackage[per-mode=symbol]{siunitx}
\RequirePackage{pdfpages}
\RequirePackage{xcolor}
\RequirePackage{calc}
\RequirePackage{etoolbox}
\RequirePackage{ifthen}

%% 圖表標題：表標題在表上方、圖標題在圖下方（延伸摘要規定，主文沿用）
\RequirePackage[labelsep=space,justification=centering,
  singlelinecheck=false]{caption}
\captionsetup[table]{position=top,skip=6pt}
\captionsetup[figure]{position=bottom,skip=6pt}
\numberwithin{equation}{chapter}
\numberwithin{figure}{chapter}
\numberwithin{table}{chapter}

%% ------------------------------------------------------------------
%% 論文資料（在 thesis-info.tex 填寫）
%% ------------------------------------------------------------------
\newcommand\ncku@def[1]{%
  \expandafter\newcommand\csname #1\endcsname[1]{%
    \expandafter\def\csname ncku@#1\endcsname{##1}}%
  \expandafter\def\csname ncku@#1\endcsname{}}
\ncku@def{titlezh}       % 中文題目
\ncku@def{titleen}       % 英文題目
\ncku@def{authorzh}      % 研究生中文姓名
\ncku@def{authoren}      % 研究生英文姓名
\ncku@def{advisorzh}     % 指導教授（中文，可用 \\ 分隔兩位）
\ncku@def{advisoren}     % 指導教授（英文）
\ncku@def{collegezh}     % 學院中文
\ncku@def{collegeen}     % 學院英文
\ncku@def{departmentzh}  % 系（所、學位學程）中文
\ncku@def{departmenten}  % 系（所、學位學程）英文
\ncku@def{keywordszh}    % 中文關鍵字
\ncku@def{keywordsen}    % 英文關鍵字
\newcounter{ncku@year}\newcounter{ncku@month}
\newcommand\defensedate[2]{\setcounter{ncku@year}{#1}\setcounter{ncku@month}{#2}}
\defensedate{\year}{\month}

\def\ncku@schoolzh{國立成功大學}
\def\ncku@schoolen{National Cheng Kung University}
\ifncku@doctor
  \def\ncku@degreezh{博士論文}
  \def\ncku@degreeen{Doctoral Dissertation}
  \def\ncku@degreefull{Doctor of Philosophy}
\else
  \def\ncku@degreezh{碩士論文}
  \def\ncku@degreeen{Master's Thesis}
  \def\ncku@degreefull{Master of Science}
\fi

%% 民國年、學年度（八月起算新學年）
\newcommand\ncku@rocyear{\the\numexpr\value{ncku@year}-1911\relax}
\newcommand\ncku@academicyear{%
  \ifnum\value{ncku@month}>7 \the\numexpr\value{ncku@year}-1911\relax
  \else\the\numexpr\value{ncku@year}-1912\relax\fi}
\newcommand\ncku@monthen{\ifcase\value{ncku@month}\or January\or February\or
  March\or April\or May\or June\or July\or August\or September\or October\or
  November\or December\fi}
\newcommand\rocyear{\ncku@rocyear}
\newcommand\academicyear{\ncku@academicyear}

%% ------------------------------------------------------------------
%% 封面／書名頁：格式規範第二、四點
%% 封面（直式）邊界：上 23 mm、下 30 mm、左 20 mm、右 20 mm
%% 內容依序：校名、系所別、論文名稱、中英文題目、研究生、指導教授、年月（學位考試通過日期）
%% ------------------------------------------------------------------
\newcommand\makecover{%
  \newgeometry{top=23mm,bottom=30mm,left=20mm,right=20mm,
    footskip=0pt,headheight=0pt,headsep=0pt}%
  \thispagestyle{empty}%
  \begin{center}\setstretch{1.25}%
    \vspace*{1mm}%
    {\fontsize{22pt}{30pt}\selectfont\bfseries \ncku@schoolzh\par}
    \vspace{6pt}
    {\fontsize{18pt}{26pt}\selectfont \ncku@collegezh\par
     \ncku@departmentzh\par}
    \vspace{14pt}
    {\fontsize{20pt}{28pt}\selectfont\bfseries \ncku@degreezh\par}
    {\fontsize{14pt}{20pt}\selectfont \ncku@schoolen\par
     \ncku@departmenten\par
     \ncku@degreeen\par}
    \vfill
    {\fontsize{20pt}{30pt}\selectfont\bfseries \ncku@titlezh\par}
    \vspace{18pt}
    {\fontsize{18pt}{26pt}\selectfont\bfseries \ncku@titleen\par}
    \vfill
    {\fontsize{16pt}{26pt}\selectfont
     \begin{tabular}{@{}r@{\quad}l@{}}
       研究生：     & \ncku@authorzh \\
       Student:    & \ncku@authoren \\[6pt]
       指導教授：   & \begin{tabular}[t]{@{}l@{}}\ncku@advisorzh\end{tabular} \\
       Advisor:    & \begin{tabular}[t]{@{}l@{}}\ncku@advisoren\end{tabular}
     \end{tabular}\par}
    \vspace{30pt}
    {\fontsize{16pt}{24pt}\selectfont
      中華民國\ \ncku@rocyear\ 年\ \the\value{ncku@month}\ 月\par
      \ncku@monthen\ \the\value{ncku@year}\par}
  \end{center}%
  \restoregeometry
  \clearpage}

%% ------------------------------------------------------------------
%% 學位考試合格證明（審定書）：第五點，裝訂於論文第二頁
%% 口試後把簽好名的掃描 PDF 放在 frontmatter/approval.pdf 即自動帶入；
%% 檔案不存在時印出佔位頁。
%% ------------------------------------------------------------------
\newcommand\makeapproval[1][frontmatter/approval.pdf]{%
  \IfFileExists{#1}
    {\includepdf[pages=-,pagecommand={\thispagestyle{empty}}]{#1}}
    {\thispagestyle{empty}%
     \begin{center}\vspace*{40mm}%
       {\Large\bfseries 學位考試合格證明（審定書）\par}
       \vspace{8pt}{\large Certificate of Approval\par}
       \vspace{30pt}
       \fbox{\parbox{0.8\textwidth}{\centering\setstretch{1.4}%
         此頁為佔位頁。\\
         口試通過後，請將委員、指導教授簽名的審定書掃描成 PDF，\\
         存為 \texttt{#1}，重新編譯即會自動取代本頁。\\[4pt]
         This is a placeholder. Save the signed certificate as\\
         \texttt{#1} and recompile.}}
     \end{center}\clearpage}}

%% ------------------------------------------------------------------
%% 前置頁標題（不編號，但列入目錄）
%% ------------------------------------------------------------------
\newcommand\frontchapter[2]{% {目錄顯示名稱}{頁面標題}
  \chapter*{#2}\phantomsection\addcontentsline{toc}{chapter}{#1}}

\newenvironment{abstractzh}
  {\frontchapter{摘要}{摘要}%
   \begin{center}\large\bfseries\ncku@titlezh\par\vspace{4pt}
     \normalsize\mdseries 研究生：\ncku@authorzh\qquad
     指導教授：{\def\\{、}\ncku@advisorzh}\par
     \ncku@schoolzh\ \ncku@collegezh\ \ncku@departmentzh\par
   \end{center}\vspace{6pt}}
  {\par\vspace{12pt}\noindent\textbf{關鍵字：}\ncku@keywordszh\clearpage}

\newenvironment{abstracten}
  {\frontchapter{Abstract}{Abstract}%
   \begin{center}\large\bfseries\ncku@titleen\par\vspace{4pt}
     \normalsize\mdseries Student: \ncku@authoren\qquad
     Advisor: {\def\\{, }\ncku@advisoren}\par
     \ncku@departmenten, \ncku@collegeen\par
     \ncku@schoolen\par
   \end{center}\vspace{6pt}}
  {\par\vspace{12pt}\noindent\textbf{Keywords:} \ncku@keywordsen\clearpage}

%% 英文延伸摘要（以中文撰寫者必附，800–1200 字）
%% 格式依「英文延伸摘要撰寫格式說明」：題目 14pt 粗體置中；作者資料 12pt 置中；
%% 段落標題 12pt 粗體置中全大寫；內文 12pt、單行間距、左右對齊、段首不縮排；
%% SUMMARY ≤ 250 字、不得引用文獻；關鍵字最多 5 個以逗號分隔。
\newenvironment{extendedabstract}
  {\clearpage\phantomsection\addcontentsline{toc}{chapter}{Extended Abstract}%
   \thispagestyle{plain}%
   \begin{center}
     {\fontsize{14pt}{18pt}\selectfont\bfseries\ncku@titleen\par}\vspace{6pt}
     {\fontsize{12pt}{15pt}\selectfont
      \ncku@authoren\par
      Advisor: {\def\\{, }\ncku@advisoren}\par
      \ncku@departmenten, \ncku@collegeen, \ncku@schoolen\par}
   \end{center}
   \begin{singlespace}\setlength{\parindent}{0pt}\setlength{\parskip}{6pt}}
  {\end{singlespace}\clearpage}
\newcommand\EAsection[1]{\par\vspace{8pt}{\centering\bfseries\MakeUppercase{#1}\par}\vspace{4pt}}
\newcommand\EAkeywords{\par\vspace{\baselineskip}\noindent\textbf{Key words:} \ncku@keywordsen\par}

\newenvironment{acknowledgements}
  {\ifncku@chinese\frontchapter{誌謝}{誌謝}\else
   \frontchapter{Acknowledgements}{Acknowledgements}\fi}
  {\clearpage}

%% 符號說明
\ifncku@chinese\def\ncku@symA{符號}\def\ncku@symB{說明}\def\ncku@symC{單位}
\else\def\ncku@symA{Symbol}\def\ncku@symB{Description}\def\ncku@symC{Unit}\fi
\newenvironment{symbols}
  {\ifncku@chinese\frontchapter{符號說明}{符號說明}\else
   \frontchapter{List of Symbols}{List of Symbols}\fi
   \begin{longtable}{@{}p{0.2\textwidth}p{0.53\textwidth}p{0.2\textwidth}@{}}
   \toprule \ncku@symA & \ncku@symB & \ncku@symC \\\midrule\endhead}
  {\bottomrule\end{longtable}\clearpage}

%% ------------------------------------------------------------------
%% 目錄：格式規範第七點的次序為 目錄 → 表目錄 → 圖目錄
%% ------------------------------------------------------------------
\RequirePackage{tocloft}
\renewcommand{\cftchapdotsep}{\cftdotsep}
\setlength{\cftbeforechapskip}{4pt}
%% 目錄類標題與其他前置頁標題一致：置中、18pt 粗體
\renewcommand{\cfttoctitlefont}{\hfill\fontsize{18pt}{24pt}\selectfont\bfseries}
\renewcommand{\cftaftertoctitle}{\hfill\null}
\renewcommand{\cftlottitlefont}{\hfill\fontsize{18pt}{24pt}\selectfont\bfseries}
\renewcommand{\cftafterlottitle}{\hfill\null}
\renewcommand{\cftloftitlefont}{\hfill\fontsize{18pt}{24pt}\selectfont\bfseries}
\renewcommand{\cftafterloftitle}{\hfill\null}
\setlength{\cftbeforetoctitleskip}{0pt}
\setlength{\cftbeforelottitleskip}{0pt}
\setlength{\cftbeforeloftitleskip}{0pt}
\setlength{\cftaftertoctitleskip}{18pt}
\setlength{\cftafterlottitleskip}{18pt}
\setlength{\cftafterloftitleskip}{18pt}
\newcommand\makelists{%
  \ifncku@chinese
    \renewcommand\contentsname{目錄}%
    \renewcommand\listtablename{表目錄}%
    \renewcommand\listfigurename{圖目錄}%
  \fi
  \begingroup\setstretch{1.2}%
  \tableofcontents\clearpage
  \phantomsection\addcontentsline{toc}{chapter}{\listtablename}%
  \listoftables\clearpage
  \phantomsection\addcontentsline{toc}{chapter}{\listfigurename}%
  \listoffigures\clearpage
  \endgroup}

%% ------------------------------------------------------------------
%% 頁碼：前置頁小寫羅馬數字，主文起阿拉伯數字，置於頁尾中央
%% （校方未規定樣式，此為常見做法）
%% ------------------------------------------------------------------
\newcommand\frontmatter{\clearpage\pagenumbering{roman}}
\newcommand\mainmatter{\clearpage\pagenumbering{arabic}}
\newcommand\backmatter{\clearpage}

%% ------------------------------------------------------------------
%% 章節標題
%% ------------------------------------------------------------------
\RequirePackage{titlesec}
\RequirePackage{zhnumber}
\ifncku@chinese
  \titleformat{\chapter}[block]{\centering\fontsize{18pt}{24pt}\selectfont\bfseries}
    {第\zhnumber{\thechapter}章}{1em}{}
  \renewcommand\figurename{圖}\renewcommand\tablename{表}
  \renewcommand\appendixname{附錄}\renewcommand\bibname{參考文獻}
\else
  \titleformat{\chapter}[display]{\centering\fontsize{18pt}{24pt}\selectfont\bfseries}
    {\chaptertitlename\ \thechapter}{8pt}{}
\fi
%% 中文版附錄標題用「附錄A」，不沿用「第X章」
\ifncku@chinese
  \appto\appendix{\titleformat{\chapter}[block]
    {\centering\fontsize{18pt}{24pt}\selectfont\bfseries}
    {\appendixname\thechapter}{1em}{}}
\fi
\titlespacing*{\chapter}{0pt}{0pt}{18pt}
\titleformat{\section}{\fontsize{14pt}{20pt}\selectfont\bfseries}{\thesection}{1em}{}
\titleformat{\subsection}{\fontsize{13pt}{18pt}\selectfont\bfseries}{\thesubsection}{1em}{}
\titlespacing*{\section}{0pt}{12pt}{6pt}
\titlespacing*{\subsection}{0pt}{9pt}{4pt}

%% ------------------------------------------------------------------
%% 參考文獻：格式規範第七點
%% 依作者姓氏字母及年代排序（sorting=nyt）；期刊依序 作者、篇名、期刊、卷、期、頁、年。
%% 採 IEEE 樣式（年代在後），改為依姓氏排序。
%% ------------------------------------------------------------------
\RequirePackage[backend=biber,style=ieee,sorting=nyt,
  dashed=false,doi=true,url=false]{biblatex}
\ifncku@chinese
  \DefineBibliographyStrings{english}{bibliography={參考文獻},references={參考文獻}}
\else
  \DefineBibliographyStrings{english}{bibliography={References},references={References}}
\fi
\ifncku@chinese\def\ncku@bibtitle{參考文獻}\else\def\ncku@bibtitle{References}\fi
\newcommand\makebibliography{\clearpage\phantomsection
  \addcontentsline{toc}{chapter}{\ncku@bibtitle}\printbibliography[title=\ncku@bibtitle]}

%% 超連結（必須最後載入）
\RequirePackage[hidelinks,bookmarksnumbered,pdfusetitle]{hyperref}
\AtBeginDocument{\hypersetup{pdftitle={\ncku@titleen},pdfauthor={\ncku@authoren},
  pdfsubject={\ncku@degreeen, \ncku@schoolen}}}

\endinput

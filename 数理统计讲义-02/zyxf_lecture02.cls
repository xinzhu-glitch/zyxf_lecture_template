%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% zyxf_lecture.cls
%% 仲英学辅讲座组 · 期末复习讲义模板（简约封面版）
%%
%% 说明：
%%  1. 封面采用简约设计（无 TikZ 复杂飘带）
%%  2. 正文环境保留原 zyxf_lecture.cls 的 tcolorbox 彩色方框设计
%%  3. 目录与超链接颜色按指定方案统一设定
%%  4. 该模板系仲英学辅讲座组组员朱新和王彬沣同学共同完成
%%
%% 更新记录：
%%  v1.2 (2026/06/14) - 将复杂 TikZ 封面替换为简约封面设计
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{zyxf_lecture}[2026/06/14 v1.2 仲英学辅讲座组讲义模板（简约封面版）]

% ==================== 基础类与选项 ====================
\LoadClass[UTF8,a4paper]{ctexart}

\RequirePackage[paperwidth=210mm,paperheight=297mm,top=25mm,bottom=25mm,
  left=22mm,right=22mm]{geometry}
\RequirePackage{tikz}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{fontspec}
\RequirePackage{anyfontsize}
\RequirePackage{amsmath,amssymb}
\RequirePackage[many]{tcolorbox}
\RequirePackage{enumitem}
\RequirePackage{pifont,manfnt,bbding}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{hyperref}
\RequirePackage{float}

\setlength{\parindent}{0pt}
\setlength{\parskip}{0.4em}

\usepackage[quiet]{xeCJK}

% ==================== 颜色定义 ====================
% ---------- 正文彩色方框颜色 ----------
\definecolor{myblue}{HTML}{4c78a8}
\definecolor{myred}{HTML}{e45756}
\definecolor{mygreen}{HTML}{54a24b}
\definecolor{myorange}{HTML}{f58518}
\definecolor{myteal}{HTML}{72b7b2}
\definecolor{mygray}{HTML}{888888}
\definecolor{lightyellow}{HTML}{fffde7}

% ---------- 简约封面专用色彩 ----------
\definecolor{themeblue}{RGB}{30, 90, 160}
\definecolor{softgray}{RGB}{126, 143, 164}
\definecolor{boxfill}{RGB}{243, 249, 255}

% ---------- 保留原有封面颜色（供其他环境使用）----------
\definecolor{mainblue}{RGB}{27,103,184}
\definecolor{textnavy}{RGB}{27,55,92}

% ---------- 超链接 ----------
\hypersetup{
  colorlinks  = true,
  linkcolor   = myblue,
  citecolor   = myblue,
  urlcolor    = myblue,
}

% ==================== 字体设置 ====================
\setmainfont{Tinos}
\setCJKmainfont[AutoFakeBold=2.6]{SimSun}
\setCJKsansfont[BoldFont={Microsoft YaHei Bold}]{Microsoft YaHei}
\newCJKfontfamily\TitleCJK[AutoFakeBold=3.2]{SimSun}
\newCJKfontfamily\SansCJK[BoldFont={Microsoft YaHei Bold}]{Microsoft YaHei}

% ==================== 封面可编辑变量 ====================
% 使用方法：在 demo.tex 中 \renewcommand 这些命令以修改封面内容。
\newcommand{\CourseTitle}{概率论与数理统计}
\newcommand{\CoverSubtitle}{期末复习讲义}
\newcommand{\CoverPart}{数理统计部分}
\newcommand{\BoxLineOne}{本讲义覆盖期末考试数理统计核心考点，}
\newcommand{\BoxLineTwo}{包含知识点回顾、易错点提醒与典型例题，}
\newcommand{\BoxLineThree}{适用于期末复习讲座使用。}
\newcommand{\SpeakerName}{朱新}
\newcommand{\CoverDate}{\today}

% ==================== 封面命令 \makecoverpage ====================
% 简约版封面
\newcommand{\makecoverpage}{%
\begingroup
\thispagestyle{empty}
\newgeometry{left=28mm,right=28mm,top=25mm,bottom=25mm}
\begin{titlepage}
  \centering
  
  \vspace*{3cm}
  {\color{themeblue}\rule{\linewidth}{2pt}}\\[0.8cm]
  {\Huge\bfseries\color{themeblue} \CourseTitle}\\[0.5cm]
  {\LARGE\bfseries \CoverSubtitle}\\[0.3cm]
  {\Large\color{softgray} ——\ \CoverPart\ ——}\\[0.8cm]
  {\color{themeblue}\rule{\linewidth}{2pt}}\\[1.5cm]
  
\begin{tcolorbox}[colback=boxfill, colframe=themeblue, width=0.85\linewidth]
  \begin{minipage}{0.15\linewidth}
    \includegraphics[width=\linewidth]{figures/zyxf_logo.png}
  \end{minipage}
  \begin{minipage}{0.8\linewidth}
    \centering\large
    \BoxLineOne\\[0.2cm]
    \BoxLineTwo\\[0.2cm]
    \BoxLineThree
  \end{minipage}
\end{tcolorbox}
  
  \vfill
  {\large 主讲人：\SpeakerName}\\[0.3cm]
  {\large\color{softgray} \CoverDate}
\end{titlepage}
\restoregeometry
\endgroup
}

% ==================== 页眉页脚 ====================
\setlength{\headheight}{16pt}
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0pt}
\fancyhead[L]{{\SansCJK\normalsize 仲英学辅讲座组}}
\fancyhead[R]{{\SansCJK\normalsize \CourseTitle\ \CoverSubtitle}}
\fancyfoot[C]{\thepage}

% ==================== 标题样式 ====================
\titleformat{\section}
  {\Large\bfseries\color{myblue}}
  {\thesection}{0.6em}{}
  [\vspace{2pt}{\color{myblue!40}\titlerule}]

\titleformat{\subsection}
  {\large\bfseries\color{myteal}}
  {\thesubsection}{0.5em}{}

\titleformat{\subsubsection}
  {\normalsize\bfseries\color{mygray}}
  {\thesubsubsection}{0.5em}{}

% ==================== 目录样式 ====================
\RequirePackage{tocloft}
\renewcommand{\cfttoctitlefont}{\hfill\Huge\bfseries\color{myblue}}
\renewcommand{\cftaftertoctitle}{\hfill}
% ========== 调整"目录"与下面条目的间距 ==========
\setlength{\cftbeforetoctitleskip}{0pt}     % 目录标题上方的间距（通常为 0）
\setlength{\cftaftertoctitleskip}{40pt}     % 目录标题下方的间距 ← 改这个！

\setlength{\cftbeforesecskip}{12pt}
\setlength{\cftbeforesubsecskip}{6pt}    % 子章节间距（需同时添加）
\renewcommand{\cftsecfont}{\Large\bfseries}
\renewcommand{\cftsecpagefont}{\large\bfseries\color{myblue}}

\renewcommand{\cftsubsecfont}{\large}
\renewcommand{\cftsubsecpagefont}{\normalsize}

% =====================================================================
%                       彩色 tcolorbox 环境
% （参考 elegantbook 风格，保留彩色方框，对应不同强调色）
% =====================================================================

% ---------- 知识点 / 定义（蓝色） ----------
\newtcolorbox{definitionbox}[1][知识点]{
  enhanced, breakable,
  colback=myblue!6, colframe=myblue,
  fonttitle=\bfseries, coltitle=white,
  colbacktitle=myblue,
  attach boxed title to top left={yshift=-2mm,xshift=3mm},
  boxed title style={boxrule=0pt,arc=2pt},
  title={#1}, arc=2pt, boxrule=0.6pt,
  top=6mm, before skip=8pt, after skip=8pt
}

% ---------- 例题（绿色） ----------
\newtcolorbox{examplebox}[1][例题]{
  enhanced, breakable,
  colback=mygreen!6, colframe=mygreen,
  fonttitle=\bfseries, coltitle=white,
  colbacktitle=mygreen,
  attach boxed title to top left={yshift=-2mm,xshift=3mm},
  boxed title style={boxrule=0pt,arc=2pt},
  title={#1}, arc=2pt, boxrule=0.6pt,
  top=6mm, before skip=8pt, after skip=8pt
}

% ---------- 重点提醒（红色） ----------
\newtcolorbox{importantbox}[1][重点提醒]{
  enhanced, breakable,
  colback=myred!6, colframe=myred,
  fonttitle=\bfseries, coltitle=white,
  colbacktitle=myred,
  attach boxed title to top left={yshift=-2mm,xshift=3mm},
  boxed title style={boxrule=0pt,arc=2pt},
  title={#1}, arc=2pt, boxrule=0.6pt,
  top=6mm, before skip=8pt, after skip=8pt
}

% ---------- 公式/方法总结（橙色） ----------
\newtcolorbox{methodbox}[1][方法总结]{
  enhanced, breakable,
  colback=myorange!6, colframe=myorange,
  fonttitle=\bfseries, coltitle=white,
  colbacktitle=myorange,
  attach boxed title to top left={yshift=-2mm,xshift=3mm},
  boxed title style={boxrule=0pt,arc=2pt},
  title={#1}, arc=2pt, boxrule=0.6pt,
  top=6mm, before skip=8pt, after skip=8pt
}

% =====================================================================
%     非彩色提示命令（避免讲义整体过于花哨）
% 这些命令不使用彩色方框，仅用细线/留白/字体强调区分层级，
% 适合大量穿插使用而不会让版面显得杂乱。
% =====================================================================

% ---------- 易错点（简洁灰框，无彩色背景） ----------
\newtcolorbox{cautionbox}[1][易错点]{
  enhanced, breakable,
  colback=white, colframe=myteal,
  fonttitle=\bfseries\color{white},
  coltitle=myblue,
  title={\ding{43}\ #1},
  boxrule=0.4pt, arc=1pt,
  left=4mm, top=2mm, bottom=2mm,
  before skip=6pt, after skip=6pt
}

% ---------- 小贴士（仅左侧色条，背景为浅黄，低饱和度） ----------
\newtcolorbox{tipbox}[1][小贴士]{
  enhanced, breakable,
  colback=lightyellow, colframe=lightyellow,
  borderline west={2pt}{0pt}{myorange},
  fonttitle=\bfseries\color{myorange!80!black},
  title={#1},
  boxrule=0pt, sharp corners,
  left=4mm, top=2mm, bottom=2mm,
  before skip=6pt, after skip=6pt
}

% ---------- 简洁分隔注记：备注/说明（纯文字，无方框） ----------
\newenvironment{remarknote}[1][说明]{%
  \par\noindent{\bfseries\color{myteal}#1.\ }\itshape
}{\par}

% ---------- 简洁分隔注记：思考/拓展（左侧细竖线，无填色） ----------
\newtcolorbox{thinkbox}[1][思考与拓展]{
  enhanced, breakable,
  colback=white, colframe=white,
  borderline west={1pt}{0pt}{mygray},
  fonttitle=\bfseries\color{mygray},
  title={#1},
  boxrule=0pt, sharp corners,
  left=4mm, top=1mm, bottom=1mm,
  before skip=6pt, after skip=6pt
}

% ---------- 练习题（无填色，仅编号加粗） ----------
\newcounter{exernum}
\newenvironment{exercisebox}[1][]{%
  \refstepcounter{exernum}%
  \par\noindent\textbf{练习 \theexernum}\ #1\par\nopagebreak
}{\par\vspace{4pt}}

% ===================讲义常用命令==========================

% ---------- 答题空白区域 answerblank ----------
% 用法：\begin{answerblank}[高度] ... \end{answerblank}
% 默认高度 5cm，会在指定位置留出带上下横线的空白区域
\newenvironment{answerblank}[1][5cm]{%
    % \par\vspace{0.3em}
    % \noindent\rule{\linewidth}{0.3pt}\par
     \vspace{#1}
    % \noindent\rule{\linewidth}{0.3pt}\par
    \vspace{3.5cm}
}{}

% ---------- 例题环境 example（无彩色框，仅标题加粗 + 横线）----------
% 计数器按 section 重置，编号格式为 章节.例题序号
\newcounter{examplecounter}[section]
\renewcommand{\theexamplecounter}{\arabic{section}.\arabic{examplecounter}}
\newenvironment{example}[1][]{%
    \refstepcounter{examplecounter}%
    \par\noindent{\bfseries\color{myblue}【例题 \theexamplecounter】}\ 
    \textbf{#1}\par
    % \noindent\rule{\linewidth}{0.4pt}\par
    \vspace{0.5em}
}{%
    \vspace{0.5em}
}

% ---------- 解答环境 solution（无框，仅灰色斜体）----------
\newenvironment{solution}{%
    \par\noindent{\bfseries\color{myteal}解：}\quad\itshape
}{%
    \par\vspace{0.5em}
}

% ---------- 知识点回顾 knowledge（无框，蓝色标题+左缩进）----------
\newenvironment{knowledge}[1]{%
    \par\noindent
    \setlength{\leftskip}{1.2em}
    \setlength{\parindent}{0pt}
    \textcolor{myblue}{\bfseries 知识点回顾：#1}\par
    % \noindent\rule{0.8\linewidth}{0.3pt}\par
    \vspace{0.3em}
}{%
    \par
    \setlength{\leftskip}{0pt}
    \vspace{0.5em}
}

% ---------- 易错点提醒 warning（无框，红色文字）----------
\newenvironment{warning}{%
    \par\noindent{\color{myred}\bfseries 易错点提醒：}\quad
    \color{myred!80!black}
}{%
    \par\vspace{0.5em}
}

% ==================== 其它常用设置 ====================
\setlist[itemize]{leftmargin=1.6em}
\setlist[enumerate]{leftmargin=1.8em}

\AtBeginDocument{
  \renewcommand{\contentsname}{{\TitleCJK 目\quad 录}}
}

\endinput
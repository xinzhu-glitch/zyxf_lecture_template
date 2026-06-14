%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% zyxf_lecture.cls
%% 仲英学辅讲座组 · 期末复习讲义模板
%%
%% 说明：
%%  1. 封面部分完全保留自 jiangyi_cover_editable.tex 的排版样式
%%     （TikZ 绘制的翻折飘带 / 圆点 / 波浪线 / 标题区 / 说明框 / 主讲人信息）;
%%  2. 正文环境参考 elegantbook.cls 的 tcolorbox 彩色方框设计;
%%  3. 目录与超链接颜色按指定方案统一设定;
%%  4. 该模板系仲英学辅讲座组组员朱新和王彬沣同学共同完成
%%  5. 模板同步上传至GitHub（https://github.com/xinzhu-glitch/zyxf_lecture_template.git），如有遗失可自行获取。
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{zhongying}[2026/06/14 v1.0 仲英学辅讲座组讲义模板]

% ==================== 基础类与选项 ====================
\LoadClass[UTF8,a4paper]{ctexart}

\RequirePackage[paperwidth=210mm,paperheight=297mm,top=25mm,bottom=25mm,
  left=22mm,right=22mm]{geometry}
\RequirePackage{tikz}
\usetikzlibrary{calc}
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

\setlength{\parindent}{0pt}
\setlength{\parskip}{0.4em}

\usepackage[quiet]{xeCJK}

% ==================== 颜色定义 ====================
% ---------- 颜色定义 ----------
\definecolor{myblue}{HTML}{4c78a8}
\definecolor{myred}{HTML}{e45756}
\definecolor{mygreen}{HTML}{54a24b}
\definecolor{myorange}{HTML}{f58518}
\definecolor{myteal}{HTML}{72b7b2}
\definecolor{mygray}{HTML}{888888}
\definecolor{lightyellow}{HTML}{fffde7}

% ---------- 超链接 ----------
\hypersetup{
  colorlinks  = true,
  linkcolor   = myblue,
  citecolor   = myblue,
  urlcolor    = myblue,
}

% 封面专用色彩（与封面模板保持一致）
\definecolor{mainblue}{RGB}{27,103,184}
\definecolor{deepblue}{RGB}{42,115,199}
\definecolor{ribbonlight}{RGB}{241,246,250}
\definecolor{ribbonback}{RGB}{209,229,248}
\definecolor{boxfill}{RGB}{243,249,255}
\definecolor{dotblue}{RGB}{214,232,248}
\definecolor{textnavy}{RGB}{27,55,92}
\definecolor{softgray}{RGB}{126,143,164}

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
\newcommand{\CoverDate}{June 13, 2026}

% ==================== 封面命令 \makecoverpage ====================
% 完整保留 jiangyi_cover_editable.tex 的版面样式（TikZ 绘制）。
% 请将图片素材放在 assets/library_building.png 与 assets/study_logo.png。
\newcommand{\makecoverpage}{%
\begingroup
\thispagestyle{empty}
\newgeometry{margin=0pt}
\noindent\begin{tikzpicture}[x=\paperwidth,y=\paperheight,remember picture, overlay]
  \useasboundingbox (current page.south west) rectangle (current page.north east);
  \begin{scope}[shift={(current page.south west)}]
  \fill[white] (0,0) rectangle (1,1);

  % -------------------- 顶部图片与翻折飘带 --------------------
  \begin{scope}
    \clip (0,1) -- (1,1) --
      (1.000,0.794)%第2条线右端点
      .. controls (0.850,0.695) and (0.620,0.631) .. (0.412,0.599)%第1条线右端点
      .. controls (0.180,0.610) and (0.055,0.660) ..     (0.000,0.704)%第1条线左端点
      -- (0,1) -- cycle;
    \node[anchor=north,inner sep=0pt] at (0.505,1.006)
      {\includegraphics[width=1.28\paperwidth]{figures/libary_building.png}};
  \end{scope}

  % 反面上半色
  \path[fill=ribbonlight]
    (0.000,0.601)%第2条线左端点
      .. controls (0.140,0.576) and (0.300,0.580) .. (0.412,0.599)%第1条线右端点
      .. controls (0.620,0.631) and (0.850,0.695) .. (1.000,0.794)%第2条线右端点
    -- (1.000,0.751)%第3条线右端点
      .. controls (0.755,0.630) and (0.365,0.538) ..
       (0.061,0.587)%第4条线左端点
      .. controls (0.051,0.589) and (0.041,0.591) ..
       (0.031,0.593)%第3条线左端点
    -- cycle;

  % 反面下半色
  \path[fill=ribbonback]
    (0.061,0.587)%第4条线左端点
      .. controls (0.365,0.538) and (0.755,0.630) .. (1.000,0.751)%第3条线右端点
    -- (1.000,0.689)%第4条线右端点
      .. controls (0.730,0.600) and (0.330,0.515) .. (0.061,0.587)%第4条线左端点
    -- cycle;

  % 正面
  \path[fill=deepblue]
    (0.000,0.704)%第1条线左端点
      .. controls (0.055,0.660) and (0.180,0.610) .. (0.412,0.599)%第1条线右端点
      .. controls (0.300,0.580) and (0.140,0.576) .. (0.000,0.601)%第2条线左端点
    -- cycle;

  % -------------------- 右侧背景圆点 --------------------
  \foreach \i in {0,...,6}{
    \foreach \j in {0,...,4}{
      \fill[dotblue] (0.856+0.024*\i,0.535+0.015*\j) circle[radius=2pt];
    }
  }

  % -------------------- 左下波浪线 --------------------
  \foreach \k in {0,...,18}{
    \pgfmathsetmacro{\off}{0.0080*\k}
    \pgfmathsetmacro{\shade}{45 - 0.58*\k}
    \pgfmathsetmacro{\opac}{0.12 + 0.0270*\k}
    \draw[draw=mainblue!\shade!white,opacity=\opac,line width=0.53pt]
      (-0.105,-0.010+0.45*\off)
        .. controls (0.030,0.020+0.950*\off) and (0.230,0.046+0.70*\off) .. (0.430,-0.026+0.040*\off);
  }

  % -------------------- 右下波浪线 --------------------
  \foreach \k in {0,...,34}{
    \pgfmathsetmacro{\off}{0.0065*\k}
    \pgfmathsetmacro{\shade}{34 - 0.48*\k}
    \pgfmathsetmacro{\opac}{0.44 - 0.0072*\k}
    \draw[draw=mainblue!\shade!white,opacity=\opac,line width=0.26pt]
      (0.600+0.0045*\k,-0.060)
        .. controls (0.705+0.0030*\k,0.004+0.16*\off) and (0.885+0.0010*\k,0.070+0.56*\off) .. (1.075,0.030+\off);
  }

  % -------------------- 主标题区 --------------------
  \node[text=mainblue,align=center] at (0.50,0.474)
    {{\TitleCJK\bfseries\fontsize{45}{54}\selectfont \CourseTitle}};

  \node[text=black,align=center] at (0.50,0.396)
    {{\TitleCJK\bfseries\fontsize{30}{36}\selectfont \CoverSubtitle}};

  \draw[softgray,line width=0.45pt] (0.325,0.354) -- (0.405,0.354);
  \draw[softgray,line width=0.45pt] (0.595,0.354) -- (0.675,0.354);
  \node[text=softgray,align=center] at (0.50,0.353)
    {{\SansCJK\bfseries\fontsize{17}{22}\selectfont \CoverPart}};

  % -------------------- 说明框 --------------------
  \draw[draw=mainblue,fill=boxfill,line width=0.72pt,rounded corners=3.2mm]
    (0.172,0.169) rectangle (0.828,0.298);

  \node[inner sep=0pt] at (0.258,0.234)
    {\includegraphics[width=23mm,height=23mm]{figures/zyxf_logo.png}};

  \node[anchor=west,text=textnavy] at (0.347,0.238)
    {\begin{tabular}{@{}l@{}}
      {\TitleCJK\bfseries\fontsize{13}{20}\selectfont \BoxLineOne}\\
      {\TitleCJK\bfseries\fontsize{13}{20}\selectfont \BoxLineTwo}\\
      {\TitleCJK\bfseries\fontsize{13}{20}\selectfont \BoxLineThree}
     \end{tabular}};

  % -------------------- 主讲人信息 --------------------
  \fill[mainblue] (0.415,0.103) circle[radius=4.6mm];
  \fill[white] (0.415,0.1075) circle[radius=1.55mm];
  \path[fill=white] (0.4092,0.0962)
    .. controls (0.4100,0.1010) and (0.4200,0.1010) .. (0.4208,0.0962)
    -- (0.4208,0.0940) -- (0.4092,0.0940) -- cycle;

  \node[anchor=west,text=textnavy] at (0.452,0.104)
    {{\TitleCJK\bfseries\fontsize{12.5}{18}\selectfont 主讲人：\SpeakerName}};
  \draw[mainblue,line width=0.55pt] (0.472,0.075) -- (0.528,0.075);
  \node[text=softgray] at (0.50,0.047)
    {{\rmfamily\bfseries\fontsize{12.5}{15}\selectfont \CoverDate}};

  \end{scope}
\end{tikzpicture}
\clearpage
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
\renewcommand{\cfttoctitlefont}{\hfill\Large\bfseries\color{myblue}}
\renewcommand{\cftaftertoctitle}{\hfill}
\setlength{\cftbeforesecskip}{6pt}
\renewcommand{\cftsecfont}{\bfseries}
\renewcommand{\cftsecpagefont}{\bfseries\color{myblue}}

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
%               非彩色提示命令（避免讲义整体过于花哨）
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

% ==================== 其它常用设置 ====================
\setlist[itemize]{leftmargin=1.6em}
\setlist[enumerate]{leftmargin=1.8em}

\AtBeginDocument{
  \renewcommand{\contentsname}{{\TitleCJK 目\quad 录}}
}

\endinput

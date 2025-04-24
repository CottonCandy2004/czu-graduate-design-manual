%% ----------------------------------------------------------------------
%%    设置类文件、导入主要宏包及基本定义
%% ----------------------------------------------------------------------

%% 类基于默认 book 类，并传递选项
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{graduate-design-manual}[22-03-2025 v0.5 CZU default class]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[12pt, a4paper]{article}

%% 文档主要使用的宏包 --- 部分宏包将在后续的类文件中导入
\RequirePackage[UTF8]{ctex}
\RequirePackage{microtype}
\RequirePackage{mathtools}  % 用于配合 amsmath 的数学工具
\RequirePackage{amssymb}    % 扩展符号集合
\RequirePackage{siunitx}    % 综合（SI）单位宏包

\RequirePackage{tabularx}   % 带有可调宽度列的表格
\RequirePackage{booktabs}   % 出版质量的表格
\RequirePackage{longtable}  % 跨页长表格支持
\RequirePackage{multirow}   % 创建跨多行的单元格

\RequirePackage{graphicx}   % 增强图片支持
\RequirePackage{float}      % 改进浮动体处理接口
\RequirePackage[labelfont=bf,justification=centering]{caption} % 标题设置：加粗、居中、小号脚注
\RequirePackage{subcaption} % 子标题支持
\RequirePackage{pdfpages}   % 引入 PDF 文档

\RequirePackage[pdfusetitle,hidelinks]{hyperref} % 超链接功能（含 pdf 标题及隐藏链接边框）
\RequirePackage[noabbrev]{cleveref} % 智能交叉引用
\RequirePackage{xcolor}     % 颜色扩展（驱动无关）
\RequirePackage{tikz}       % 绘制 PostScript 与 PDF 图形
\RequirePackage{xspace}     % 定义“不吞空格”的命令
\RequirePackage{microtype}  % 版式精修（追求完美）

\RequirePackage{geometry}   % 设置页面尺寸
\RequirePackage{titlesec}   % 章节标题格式选择
\RequirePackage{titletoc}   % 目录标题格式选择
\RequirePackage{fancyhdr}   % 页眉页脚控制
\RequirePackage{enumitem}   % 控制 itemize、enumerate、description 布局
\RequirePackage{etoolbox}   % 编程工具箱
\RequirePackage{iftex}      % 条件判断支持多编译器
\RequirePackage{datetime}   % 更改 \today 格式
% \RequirePackage{zhnumber} % 将章节编号改为中文
\RequirePackage{xeCJKfntef}
\RequirePackage{ulem}
\RequirePackage{calc}


%% 建立副标题、主题、单位、封面图片及作者列表相关命令
\newCJKfontfamily{\boldheiti}[AutoFakeBold={3}]{SimHei}
\newCJKfontfamily{\boldsongti}[AutoFakeBold={4}]{SimSun}
\newfontfamily{\boldtimesnewroman}[AutoFakeBold=3]{Times New Roman}
\newCJKfontfamily{\kai}{KaiTi}

\renewcommand*{\songti}{\CJKfamily{boldsongti}}
\renewcommand*{\heiti}{\CJKfamily{boldheiti}}
\newcommand*{\subtitle}[1]{\def\@subtitle{#1}}
\newcommand*{\subject}[1]{\def\@subject{#1}}
\newcommand*{\school}[1]{\def\@school{#1}}
\newcommand*{\classname}[1]{\def\@classname{#1}}
\newcommand*{\coverimage}[1]{\def\@coverimage{#1}}
\newcommand*{\covertable}[1]{\def\@covertable{#1}}
\newcommand*{\classid}[1]{\def\@classid{#1}}
\newcommand*{\class}[1]{\def\@class{#1}}
\newcommand*{\academy}[1]{\def\@academy{#1}}
\newcommand*{\id}[1]{\def\@id{#1}}
\newcommand*{\field}[1]{\def\@field{#1}}
\newcommand*{\Instructor}[1]{\def\@Instructor{#1}}
\newcommand*{\InstructorTitle}[1]{\def\@InstructorTitle{#1}}
\newcommand*{\ReviewingTeacher}[1]{\def\@ReviewingTeacher{#1}}
\newcommand*{\ReviewingTeacherTitle}[1]{\def\@ReviewingTeacherTitle{#1}}
\newcommand*{\thedate}[2]{\def\@Year{#1}\def\@Month{#2}}
%% 设置页边距（比默认略小）
\geometry{a4paper,left=2.6cm, right=2.1cm, top=2.5cm, bottom=2.1cm}
\renewcommand\normalsize{\fontsize{12pt}{20pt}\selectfont}
\setlength{\headheight}{15pt}

%% ----------------------------------------------------------------------
%%    设置字体
%% ----------------------------------------------------------------------
\setcounter{secnumdepth}{3}
\ifPDFTeX
    %% pdfLaTeX 模式：使用 Palatino 作为正文字体，Roboto Slab 为标题字体
    \RequirePackage[T1]{fontenc}  % 选择 T1 字体编码
    \RequirePackage{newpxtext}    % 类似 Palatino 的字体...
    \RequirePackage{newpxmath}    % ...及数学支持

    % \newcommand{\songti}{\fontfamily{RobotoSlab-TLF}\fontseries{light}\selectfont}
    \newcommand{\largetitlestyle}{\fontfamily{SimHei}\selectfont}
\else
    %% XeLaTeX 或 LuaLaTeX 模式：使用 TU Delft 字体（参见官网）
    \RequirePackage[no-math]{fontspec} % 高级字体选择

    %% 使用 Arial 作为正文字体，Roboto Slab 作为标题字体
    \setmainfont{Times New Roman}[AutoFakeBold=3]
    \setmathsf{SimSun}
    \setmathtt{SimSun}
    \setCJKmainfont{SimSun} % 设置中文字体为宋体（SimSun）
    \setCJKsansfont{SimHei} % 设置无衬线字体为微软雅黑
    \setCJKmonofont{KaiTi} % 设置等宽字体为仿宋
    \newfontfamily\titlestyle{SimHei}
    \newfontfamily\largetitlestyle{SimHei}
    \newfontfamily\Times{Times New Roman}
    \newfontfamily\zhongsong{STZhongsong}
\fi
%% 设置加粗中文字体
\newCJKfontfamily{\boldzhongsong}[AutoFakeBold={3.17}]{STZhongsong}
\renewcommand*{\zhongsong}{\CJKfamily{boldzhongsong}}

%% ----------------------------------------------------------------------
%%    格式化标题及目录
%% ----------------------------------------------------------------------

% 新增：设置正文整体格式：使用小四号宋体（12pt），固定行距20pt，首行缩进2em；字间距加宽0.2磅
\setlength{\parindent}{2em}
\RequirePackage{microtype} % 如果没有在前面加载过这个包添加此行
\microtypesetup{tracking=true}
% \microtypesetup{tracking=true}
% \SetTracking{encoding=*}{20} % 正值表示增加字间距，20表示0.2磅，因为单位是0.01em
\renewcommand{\normalsize}{\songti\fontsize{12pt}{20pt}\selectfont}


% 调整章节标题格式（二号粗黑体，居中，段前1.5行、段后1行）

% \titleformat{\section}[block]
%   {\centering\bfseries\heiti\fontsize{22pt}{20pt}\selectfont}
%   {第{\Times\arabic{section}}\heiti 章 }
%   {0.5em}
%   {}
% \titlespacing*{\section}{0pt}{1.5\baselineskip}{1\baselineskip}
% 调整章节标题格式（二号粗黑体，居中，段前1.5行、段后1行）
\titleformat{\section}[block]
  {\centering\bfseries\heiti\fontsize{22pt}{20pt}\selectfont\spaceskip=0.2em}
  {第{\Times\arabic{section}}\heiti 章 }
  {0.5em}
  {}
\titlespacing*{\section}{0pt}{1.5\baselineskip}{1\baselineskip}
% 定义章节换页
\let\oldsection\section
\renewcommand{\section}{\clearpage\oldsection}

% 调整节标题格式（三号粗黑体，居左，段前0.5行、段后0.5行）
\titleformat{\subsection}
    {\bfseries\heiti\fontsize{16pt}{20pt}\selectfont}
    {\bfseries\Times\arabic{section}.\arabic{subsection} }
    {5pt}
    {}
\titlespacing{\subsection}{0pt}{0.5\baselineskip}{0.5\baselineskip}
% 调整子节标题格式（四号粗黑体，居左，段前0.5行、段后0.5行）
\titleformat{\subsubsection}
    {\bfseries\heiti\fontsize{14pt}{20pt}\selectfont}
    {\Times\arabic{section}.\arabic{subsection}.\arabic{subsubsection}}
    {5pt}
    {}
\titlespacing{\subsubsection}{0pt}{0.5\baselineskip}{0.5\baselineskip}


%% 章节标题及间距格式
% \titleformat{\chapter}[display]
%     {\flushright}
%     {\fontsize{96}{96}\selectfont\largetitlestyle\thechapter}
%     {0pt}
%     {\Huge\songti}
% \titlespacing*{\chapter}{0pt}{0pt}{2\baselineskip}

% %% 小节标题及间距格式
% \titleformat{\section}[block]
%   {\centering\bfseries\heiti\fontsize{22pt}{20pt}\selectfont}
%   {第{\Times\arabic{section}} 章 }
%   {0.5em}
%   {}
% \titlespacing*{\section}{0pt}{1pt}{0pt}
% \let\oldsection\section
% \renewcommand{\section}{\clearpage\oldsection}
% %% 子小节标题及间距格式
% \titleformat{\subsection}
%     {\bfseries\heiti\fontsize{16pt}{20pt}\selectfont}
%     {\bfseries\Times\arabic{section}.\arabic{subsection} }
%     {5pt}
%     {}
% \titlespacing{\subsection}{0pt}{1pt}{0pt}

% %% 子子小节标题及间距格式
% \titleformat{\subsubsection}
%     {\bfseries\heiti\fontsize{14pt}{20pt}\selectfont}
%     {\Times\arabic{section}.\arabic{subsection}.\arabic{subsubsection}}
%     {5pt}
%     {}
% \titlespacing{\subsubsection}{0pt}{1pt}{0pt}



%% ----------------------------------------------------------------------
%%    页眉页脚设置
%% ----------------------------------------------------------------------

%% 页眉页脚设置：plain 页面的页眉页脚格式
% \fancypagestyle{plain}{%
%     \fancyhf{}
%     \fancyhead{} % 清空页眉
%     \renewcommand{\headrulewidth}{0pt}
%     \fancyfoot[C]{\songti\thepage}}
\pagestyle{fancy} % 设置默认样式及额外更改
\setlength{\headheight}{20.0pt}
\fancyhead{}
\fancyhf{}
\fancyhead[C]{\fontsize{10.5pt}{12pt}\kai{计算机信息工程学院毕业设计说明书}} % 页眉中间内容
\renewcommand{\headrulewidth}{0.4pt} % 增加页眉下划线
\fancyfoot[C]{\songti\thepage}

% 定义摘要页专用页眉格式（从摘要开始无页码）
\fancypagestyle{abstract}{
    \fancyhf{}
    \fancyhead[C]{\fontsize{10.5pt}{12pt}\kai{计算机信息工程学院毕业设计说明书}}%
    \renewcommand{\headrulewidth}{0.4pt}%
    \fancyfoot{}
}

% 定义英文摘要页专用页眉格式（无页码，页眉显示“ABSTRACT”，Times New Roman 五号居中）
\fancypagestyle{englishabstract}{
    \fancyhf{}
    \fancyhead[C]{\fontspec{Times New Roman}\fontsize{10.5pt}{12pt}\selectfont ABSTRACT}
    \renewcommand{\headrulewidth}{0.4pt}
}
%% ----------------------------------------------------------------------
%%    封面页 \makecover 命令设置
%% ----------------------------------------------------------------------

% 定义 \DynamicUnderline 命令
\newcommand{\DynamicUnderline}[1]{%
    % 动态计算标题内容的自然宽度
    \settowidth{\@tempdima}{\strut\centering\textbf{\zhongsong\fontsize{18pt}{18pt}\selectfont #1}}%
    % 绘制标题节点
    \node[right=1mm, anchor=north west](title) at (titleName.north east) {%
        \begin{minipage}[t][2.8cm][t]{9.4cm}
            \color{black}\zhongsong\fontsize{18pt}{45pt}\centering\selectfont
            #1
        \end{minipage}
    };
    % 根据自然宽度决定下划线数量
    \ifdim\@tempdima<9.4cm
        % 如果标题宽度小于 9.4cm，则绘制一条线
        \draw (title.west)++(0mm,6mm) -- +(94mm,0cm); % 第一条下划线
    \else
        % 如果标题宽度大于等于 9.4cm，则绘制两条线
        \draw (title.west)++(0mm,6mm) -- +(94mm,0cm); % 第一条下划线
        \draw (title.south west)++(0mm,1mm) -- +(94mm,0cm); % 第二条下划线
    \fi
}

\newcommand*{\makecover}{
    %% 使用 Tikz 库进行定位，并清除页眉页脚
    \usetikzlibrary{positioning}
    \thispagestyle{empty}

    %% 使用 Tikz 构造封面
    \begin{tikzpicture}[overlay,remember picture]
        \node[shape=rectangle,draw=black,minimum width =1.6cm, minimum height = 0.65cm,below left = 1.9cm and 2.6cm] at (current page.north east) {\songti\@classid};

        % \node[below=6cm] at (current page.north) {%
        %     \color{black}\Times\fontsize{50}{50}CHANGZHOU\hspace{2em}INSTITUTE\hspace{2em}OF\hspace{2em}TECHNOLOGY};

        \node[below=3.0cm, xshift=5mm] at (current page.north) {%
            \includegraphics[width=0.5\linewidth]{figures/cit-name.pdf}};

        %% 添加标题
        \node[below=8.5cm, xshift=5mm] at (current page.north) {%
            %% 格式化并添加标题
            \color{black}\centering\zhongsong\fontsize{26pt}{26pt}{\textbf{毕\hspace{0.5em}业\hspace{0.5em}设\hspace{0.5em}计\hspace{0.5em}说\hspace{0.5em}明\hspace{0.5em}书}}};

        \node[below right=11.00cm and 4.20cm](titleName) at (current page.north west) {%
            \color{black}\raggedleft\zhongsong\fontsize{18pt}{18pt}{\textbf{\hspace{36pt}题目：}}};
        % 调用动态下划线绘制命令，传入标题内容
        \DynamicUnderline{\@title}

        \node[below left=1.25cm and 0.1cm,anchor=north east](Academy) at (title.south west) {
            \color{black}\raggedright\songti\fontsize{15pt}{33pt}{二级学院：}};
        \node[right=1mm,minimum height = 0.6cm,minimum width =9.4cm](AcademyContents) at (Academy.east){
            \color{black}\centering\songti\fontsize{15pt}{33pt}{\@academy}};
        \draw (AcademyContents.south west) -- (AcademyContents.south east);
        
        \node[below left=0.8cm and 0cm](Field) at (Academy.south east) {%
            \color{black}\raggedright\songti\fontsize{15pt}{33pt}{专\hspace{30pt}业：}};
        \node[right=0.1cm,minimum height = 0.6cm,minimum width =3.5cm](FieldContents) at (Field.east){
            \color{black}\centering\songti\fontsize{15pt}{33pt}{\@field}};
        \draw (FieldContents.south west) -- (FieldContents.south east);

        \node[below left=0.8cm and 0cm, minimum height = 0.6cm,minimum width =3.5cm](ClassContents) at (AcademyContents.south east){
            \color{black}\centering\fontsize{15pt}{33pt}\Times{\@class}};
        \draw (ClassContents.south west) -- (ClassContents.south east);
        \node[left=0.1cm](Class) at (ClassContents.west) {%
            \color{black}\raggedright\fontsize{15pt}{33pt}{班级：}};

        \node[below left=0.8cm and 0cm](Name) at (Field.south east) {%
            \color{black}\raggedleft\songti\fontsize{15pt}{33pt}{学生姓名：}};
        \node[right=0.1cm,minimum height = 0.6cm,minimum width =3.5cm](NameContents) at (Name.east){
            \color{black}\centering\fontsize{15pt}{33pt}\Times{\@author}};
        \draw (NameContents.south west) -- (NameContents.south east);

        \node[below left=0.8cm and 0cm](Id) at (Class.south east) {%
            \color{black}\raggedright\songti\fontsize{15pt}{33pt}{学号：}};
        \node[right=0.1cm,minimum height = 0.6cm,minimum width =3.5cm](IdContents) at (Id.east){
            \color{black}\centering\fontsize{15pt}{33pt}\Times{\@id}};
        \draw (IdContents.south west) -- (IdContents.south east);

        \node[below left=0.8cm and 0cm](Instructor) at (Name.south east) {%
            \color{black}\raggedright\songti\fontsize{15pt}{33pt}{指导教师：}};
        \node[right=0.1cm,minimum height = 0.6cm,minimum width =3.5cm](InstructorContents) at (Instructor.east){
            \color{black}\centering\songti\fontsize{15pt}{33pt}{\@Instructor}};
        \draw (InstructorContents.south west) -- (InstructorContents.south east);

        \node[below left=0.8cm and 0cm](InstructorTitle) at (Id.south east) {%
            \color{black}\raggedright\songti\fontsize{15pt}{33pt}{职称：}};
        \node[right=0.1cm,minimum height = 0.6cm,minimum width =3.5cm](InstructorTitleContents) at (InstructorTitle.east){
            \color{black}\centering\fontsize{15pt}{33pt}\Times{\@InstructorTitle}};
        \draw (InstructorTitleContents.south west) -- (InstructorTitleContents.south east);

        \node[below left=0.8cm and 0cm](ReviewingTeacher) at (Instructor.south east) {%
            \color{black}\raggedright\songti\fontsize{15pt}{33pt}{评阅教师：}};
        \node[right=0.1cm,minimum height = 0.6cm,minimum width =3.5cm](ReviewingTeacherContents) at (ReviewingTeacher.east){
            \color{black}\centering\songti\fontsize{15pt}{33pt}{\@ReviewingTeacher}};
        \draw (ReviewingTeacherContents.south west) -- (ReviewingTeacherContents.south east);

        \node[below left=0.8cm and 0cm](ReviewingTeacherTitle) at (InstructorTitle.south east) {%
            \color{black}\raggedright\songti\fontsize{15pt}{33pt}{职称：}};
        \node[right=0.1cm,minimum height = 0.6cm,minimum width =3.5cm](ReviewingTeacherTitleContents) at (ReviewingTeacherTitle.east){
            \color{black}\centering\fontsize{15pt}{33pt}\Times{\@ReviewingTeacherTitle}};
        \draw (ReviewingTeacherTitleContents.south west) -- (ReviewingTeacherTitleContents.south east);
        
        \node[above=3.40cm, xshift=5mm] at (current page.south) {
            \color{black}\centering\fontsize{15pt}{15pt}\Times{\@Year}\songti{年}\Times{\@Month}\songti{月}};
    \end{tikzpicture}
    \newpage
}

%% ----------------------------------------------------------------------
%%    所有表格默认字号为 10.5pt
%% ----------------------------------------------------------------------

\AtBeginEnvironment{tabular}{\fontsize{10.5pt}{12pt}\selectfont}
\AtBeginEnvironment{tabularx}{\fontsize{10.5pt}{12pt}\selectfont}
\AtBeginEnvironment{longtable}{\fontsize{10.5pt}{12pt}\selectfont}

%% ----------------------------------------------------------------------
%%    自定义图表编号格式并居中题注
%% ----------------------------------------------------------------------

\DeclareCaptionFont{captionsize}{\fontsize{10.5pt}{8pt}\selectfont}

% 图表编号按章节编号
\RequirePackage{chngcntr}
\counterwithin{figure}{section}
\counterwithin{table}{section}

% 定义编号格式：图4-1
\renewcommand{\thefigure}{\thesection-\arabic{figure}}
\renewcommand{\thetable}{\thesection-\arabic{table}}

\captionsetup[figure]{
    font=captionsize,           % 10.5pt
    labelfont=normalfont,       % 编号不加粗
    justification=centering,    % 居中对齐
    labelsep=space,             % “图4-1[空格]说明文字”
    name=图                     % 图编号前缀
}

\captionsetup[table]{
    font=captionsize,
    labelfont=normalfont,
    justification=centering,
    labelsep=space,
    name=表
}


%% ----------------------------------------------------------------------
%%    listings 环境设置
%% ----------------------------------------------------------------------

\RequirePackage{listings} % 代码高亮环境

\lstset{
  basicstyle=\ttfamily\footnotesize,  % 代码字体样式
  backgroundcolor=\color{gray!10},    % 背景颜色
  keywordstyle=\color{red!75!black},  % 关键字样式
  stringstyle=\color{green!40!black}, % 字符串样式
  commentstyle=\color{blue!30!black}, % 注释样式
  numbers=left,                       % 左侧显示行号
  numbersep=5pt,                      % 行号与代码之间的距离
  numberstyle=\tiny,                  % 行号字体
  breaklines=true,                    % 自动换行
}

%% ----------------------------------------------------------------------
%%    设置文献引用格式为 GB/T 7714-2015
%% ----------------------------------------------------------------------
\RequirePackage{gbt7714}
\bibliographystyle{gbt7714-numerical}   % 选择使用顺序编码制


%% ----------------------------------------------------------------------
%%    设置公式编号按章节编号，并修改格式为 1-1
%% ----------------------------------------------------------------------

\RequirePackage{chngcntr}   % 修改计数器
\counterwithin{equation}{section} % 公式编号按章节编号
\renewcommand{\theequation}{\thesection-\arabic{equation}} % 修改公式编号格式

% 全局调整 itemize 环境的行距
\setlist[itemize]{parsep=0pt, itemsep=0pt, topsep=0pt, partopsep=0pt}
\setlist[enumerate]{parsep=0pt, itemsep=0pt, topsep=0pt, partopsep=0pt}
% 定义一个新的环境
\newenvironment{preamble}
{
    \clearpage
    % 使用罗马数字进行页码编号
    \pagenumbering{roman}
    \section*{前言}
    \vspace{1em}
    \thispagestyle{fancy}
    % 插入前言部分（前言内容写到 content 里）
    \addcontentsline{toc}{section}{前言}
}
{
    % 目录结束后，清页并开始阿拉伯数字页码（页码自动从1开始）
    \clearpage
    \pagenumbering{arabic}
}

\newcommand{\contents}
{
% 使用罗马数字进行页码编号
\renewcommand{\cftsecfont}{\bfseries\heiti\fontsize{12pt}{12pt}\selectfont} % 修改为 bold heiti
\renewcommand{\cftsecpagefont}{\songti\fontsize{12pt}{12pt}\selectfont} % 统一页码字体为12pt
\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}} % 标题与页码之间用.连接
\renewcommand{\cftdotsep}{1.5}
% 新增：为节数字添加前缀“第”和后缀“章”
\renewcommand{\cftsecpresnum}{第}
\renewcommand{\cftsecaftersnum}{章}

% 为目录中节数字分配固定宽度（减小宽度以缩小数字与文字之间的空隙）
\setlength{\cftsecnumwidth}{4em}
% 同时为小节和子小节分配固定宽度（保持与节数字一致）
\setlength{\cftsubsecnumwidth}{1.8em}
\setlength{\cftsubsubsecnumwidth}{2.5em}

% 新增：为目录中小节和子小节设置分隔符（去掉尾部多余的点）
\renewcommand{\cftsubsecpresnum}{}
\renewcommand{\cftsubsecaftersnum}{}
\renewcommand{\cftsubsubsecpresnum}{}
\renewcommand{\cftsubsubsecaftersnum}{}

% 调整目录页码字体为12pt宋体
\renewcommand{\cftsubsecpagefont}{\songti\fontsize{12pt}{12pt}\selectfont}
\renewcommand{\cftsubsubsecpagefont}{\songti\fontsize{12pt}{12pt}\selectfont}

% 新增：统一各级目录项段前段后间距为0.5行
% \setlength{\cftbeforesecskip}{0.5\baselineskip}
% \setlength{\cftbeforesubsecskip}{0.5\baselineskip}
% \setlength{\cftbeforesubsubsecskip}{0.5\baselineskip}

% 使用罗马数字进行页码编号
\pagenumbering{Roman}

% 自定义目录标题：居中且22pt字号
\renewcommand{\contentsname}{\centering\fontsize{22pt}{20pt}\selectfont\heiti{目录}\par}

% 插入目录（本处会自动生成目录内容）
\tableofcontents
\thispagestyle{fancy} % 强制目录页面应用 fancy 页眉页脚

% 目录结束后，清页并开始阿拉伯数字页码（页码自动从1开始）
\clearpage
\pagenumbering{arabic}
}

\newenvironment{englishabstract}[1]
{
\begin{titlepage}
    \thispagestyle{englishabstract} % 应用英文摘要页眉格式，无页码
	\begin{center}
        {\fontspec{Arial}\bfseries\fontsize{14pt}{16pt}\selectfont \MakeUppercase{#1}} % 英文标题，全大写，Arial 四号加粗
        \vspace{1em} % 标题与摘要的间距
        \\
        {\fontspec{Arial}\bfseries\fontsize{14pt}{16pt}\selectfont ABSTRACT} % Abstract标题，Arial 四号加粗
	\end{center}
	
	\vspace{1em} % 摘要与正文的间距
    \fontspec{Times New Roman}\fontsize{12pt}{15pt}\selectfont
}
{
\end{titlepage}
}

\newenvironment{cnabstract}[1]
{
\begin{titlepage}
    \thispagestyle{abstract} % 使用摘要专用页眉格式（无页码）
    \begin{center}
        {\songti\bfseries\fontsize{16pt}{16pt}\selectfont #1} % 三号宋体（示例，请按要求替换）
        \vspace{1em}
        \\ 
        {\songti\bfseries\fontsize{12pt}{12pt}\selectfont 摘~~要} % 小四号宋体加粗，居中
    \end{center}
    
    \vspace{1em} % 摘要标题与正文间距
    
    % 直接书写摘要正文，不使用固定宽度环境
    \setlength{\parindent}{2em} % 设置段落缩进
}
{
\end{titlepage}
}
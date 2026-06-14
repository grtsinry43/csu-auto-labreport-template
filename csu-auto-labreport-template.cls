%%==============================================================================
%%  csu-auto-labreport-template.cls
%%  中南大学 自动化学院 本科生实验报告 · LaTeX 模板 (文档类)
%%
%%  本模板按照《中南大学自动化学院实验报告参考格式 (A4)》规范进行 1:1 复刻。
%%  适用于自动化学院本科生各课程实验报告的排版。
%%
%%  【设计与复刻要点】
%%  1. 页面布局：基于 A4 纸张，通过 geometry 宏包精确设定文字区与正文边框的位置，
%%     使生成的 PDF 版式与官方 Word 模板完全一致。
%%  2. 首页表头：固定高度 parbox 容器，确保后续正文黑框在首页的起始高度绝对固定，
%%     不会因为表头填写字数的多少而导致框线上下位移。
%%  3. 信息表单：使用 tabularx 配合自定义下划线填空宏，文字在下划线上方完美居中，
%%     且在多列布局下自动伸缩填满整行。
%%  4. 正文边框：通过 eso-pic 与 TikZ 在每页背景图层动态绘制 0.5pt 的单线封闭黑框，
%%     实现正文框跨页自动闭合、下一页自动延续的报式效果。
%%  5. 内部排版：宋体小四号字，20pt 固定行距，首行缩进 2 字符，列表环境紧凑对齐，
%%     图表标题按“小节-序号”格式自动重置与排版。
%%
%%  【编译要求】
%%  1. 编译引擎：必须使用 XeLaTeX (进行中文及系统/本地字体的高级渲染)。
%%  2. 字体配置：内置中文字体随模板包附带于 `./fonts/` 目录中，无需手动安装至系统，
%%     保证跨平台、跨设备编译结果百分之百一致。
%%==============================================================================

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{csu-auto-labreport-template}[2026/06/14 v3.1 CSU Automation Lab Report Template]

% 将未定义的选项传递给基类 article
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[a4paper,12pt]{article}

%%------------------------------------------------------------------------------
%% 1. 依赖宏包加载
%%------------------------------------------------------------------------------
\RequirePackage{amsmath,amssymb}           % 数学公式与符号支持
\RequirePackage{graphicx}                  % 插图支持
\RequirePackage{fontspec}                  % 西文字体配置接口
\RequirePackage{xeCJK}                     % 中文混排与字体配置

% 页面几何布局设定
% top=26mm, bottom=29mm, left=27.14mm, right=12.13mm
% 确保正文文字区在 TikZ 背景封闭边框内留有约一行的上下内部空隙，排版视觉更加匀称，不贴边
\RequirePackage[a4paper,
  top=26mm,bottom=29mm,left=27.14mm,right=12.13mm,
  headsep=6mm,footskip=14mm]{geometry}

\RequirePackage{tabularx}                  % 自适应宽度表格
\RequirePackage{array}                     % 表格列格式增强
\RequirePackage{booktabs}                  % 学术三线表
\RequirePackage{enumitem}                  % 列表环境控制（用于紧凑间距）
\RequirePackage[justification=centering]{caption} % 图表标题居中
\RequirePackage[normalem]{ulem}            % 下划线修饰（用于表头填空）
\RequirePackage{tikz}                      % 绘图引擎（用于绘制背景框、流程图等）
\RequirePackage{eso-pic}                  % 页面背景图层控制
\RequirePackage{fancyhdr}                  % 页眉页脚设置

%%------------------------------------------------------------------------------
%% 2. 关键几何常量定义
%%------------------------------------------------------------------------------
\newlength{\csu@subindent}\setlength{\csu@subindent}{7.865mm} % 副标题左右缩进量
\def\csu@titlescale{0.48}                                      % 主标题字宽水平压缩比例 (48%)
\def\csu@titlekern{10.6pt}                                     % 主标题字间距（实测 126.7mm 对齐）

% 正文框页面绝对坐标定位（自页面左上角，与 A4 尺寸及 Word 导出实测对齐）
\def\csu@boxleft{27.14mm}                                      % 封闭边框左边距
\def\csu@boxright{12.13mm}                                     % 封闭边框右边距
\def\csu@boxbottom{277.3mm}                                    % 封闭边框底边距
\def\csu@boxtopone{154mm}                                      % 首页正文框顶端起点（避开表头）
\def\csu@boxtoprest{19.3mm}                                    % 续页正文框顶端起点

\newlength{\csu@headboxht}\setlength{\csu@headboxht}{128mm}    % 表头固定高度容器 (确保首页框顶绝对固定)
\newlength{\csu@bodyindentL}\setlength{\csu@bodyindentL}{9.3mm} % 正文内容左侧缩进 (避开左边框)
\newlength{\csu@bodyindentR}\setlength{\csu@bodyindentR}{9.3mm} % 正文内容右侧缩进 (避开右边框)

%%------------------------------------------------------------------------------
%% 3. 字体与字号配置
%%------------------------------------------------------------------------------
% 优先加载 TeX Gyre Termes 字体，其次加载系统 Times New Roman
\IfFontExistsTF{texgyretermes-regular.otf}{%
  \setmainfont{texgyretermes}[
    Extension=.otf,UprightFont=*-regular,BoldFont=*-bold,
    ItalicFont=*-italic,BoldItalicFont=*-bolditalic]%
}{%
  \IfFontExistsTF{Times New Roman}{\setmainfont{Times New Roman}}{}%
}

% 中文字体从本地 fonts/ 目录免安装加载，确保各平台一致性
\setCJKmainfont[Path=fonts/]{simsun.ttc}                  % 默认中文字体：宋体
\newCJKfontfamily\songti[Path=fonts/]{simsun.ttc}         % 宋体
\newCJKfontfamily\heiti[Path=fonts/]{simhei.ttf}          % 黑体
\newCJKfontfamily\kaishu[Path=fonts/]{simkai.ttf}          % 楷体
\newCJKfontfamily\fangsong[Path=fonts/]{simfang.ttf}      % 仿宋
\newCJKfontfamily\hwkai[Path=fonts/,AutoFakeBold=2.5]{STKaiti.ttf}     % 华文楷体（副标题）
\newCJKfontfamily\heititle[Path=fonts/,AutoFakeBold=3]{simhei.ttf}     % 主标题加粗黑体
\xeCJKsetup{AutoFakeBold=2.5}                             % 自动粗体配置

% 预设常用标准字号
\newcommand{\chuhao}{\fontsize{42}{50}\selectfont}         % 初号
\newcommand{\xiaoer}{\fontsize{18}{27}\selectfont}         % 小二
\newcommand{\sanhao}{\fontsize{16}{24}\selectfont}         % 三号
\newcommand{\sihao}{\fontsize{14}{20}\selectfont}          % 四号
\newcommand{\xiaosi}{\fontsize{12}{24}\selectfont}         % 小四
\newcommand{\wuhao}{\fontsize{10.5}{15}\selectfont}        % 五号

%%------------------------------------------------------------------------------
%% 4. 实验报告元信息定义与管理
%%------------------------------------------------------------------------------
\newcommand{\@course}{}\newcommand{\course}[1]{\renewcommand{\@course}{#1}}
\newcommand{\@major}{}\newcommand{\major}[1]{\renewcommand{\@major}{#1}}
\newcommand{\@classno}{}\newcommand{\classno}[1]{\renewcommand{\@classno}{#1}}
\newcommand{\@stuname}{}\newcommand{\stuname}[1]{\renewcommand{\@stuname}{#1}}
\newcommand{\@stuid}{}\newcommand{\stuid}[1]{\renewcommand{\@stuid}{#1}}
\newcommand{\@planweek}{}\newcommand{\planweek}[1]{\renewcommand{\@planweek}{#1}}
\newcommand{\@plansession}{}\newcommand{\plansession}[1]{\renewcommand{\@plansession}{#1}}
\newcommand{\@realweek}{}\newcommand{\realweek}[1]{\renewcommand{\@realweek}{#1}}
\newcommand{\@realsession}{}\newcommand{\realsession}[1]{\renewcommand{\@realsession}{#1}}
\newcommand{\@place}{}\newcommand{\place}[1]{\renewcommand{\@place}{#1}}
\newcommand{\@benchno}{}\newcommand{\benchno}[1]{\renewcommand{\@benchno}{#1}}
\newcommand{\@teacher}{}\newcommand{\teacher}[1]{\renewcommand{\@teacher}{#1}}
\newcommand{\@advisor}{}\newcommand{\advisor}[1]{\renewcommand{\@advisor}{#1}}
\newcommand{\@reviewer}{}\newcommand{\reviewer}[1]{\renewcommand{\@reviewer}{#1}}
\newcommand{\@score}{}\newcommand{\score}[1]{\renewcommand{\@score}{#1}}

%%------------------------------------------------------------------------------
%% 5. 页眉页脚设定
%%------------------------------------------------------------------------------
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}                       % 清除默认页眉横线
\fancyfoot[C]{\fangsong\wuhao\thepage}                    % 页脚居中显示仿宋五号页码

%%------------------------------------------------------------------------------
%% 6. 正文外框动态绘制机制
%%------------------------------------------------------------------------------
\newif\ifcsu@inbody \csu@inbodyfalse                      % 开关：仅在 \makehead 之后绘制正文框
\newcommand{\csu@drawbox}{%
  \ifcsu@inbody
    \begingroup
      \ifnum\value{page}=1 \def\csu@boxtop{\csu@boxtopone}\else
        \def\csu@boxtop{\csu@boxtoprest}\fi
      \begin{tikzpicture}[remember picture,overlay]
        \draw[line width=0.5pt]
          ([xshift=\csu@boxleft,yshift=-\csu@boxtop]current page.north west)
          rectangle
          ([xshift=-\csu@boxright,yshift=-\csu@boxbottom]current page.north west -| current page.north east);
      \end{tikzpicture}%
    \endgroup
  \fi}
\AddToShipoutPictureBG{\csu@drawbox}                       % 挂载至背景绘制图层

%%------------------------------------------------------------------------------
%% 7. 辅助排版宏与填空线实现
%%------------------------------------------------------------------------------
% 铺满整行文字区容器
\newcommand{\csu@fullrow}[1]{\noindent#1\par}

% 级联压缩算法实现主标题水平压缩 48% 并指定字距
\newcounter{csu@ci}
\newcommand{\csu@bigtitle}[1]{%
  {\heititle\chuhao
   \setcounter{csu@ci}{0}%
   \@tfor\csu@ch:=#1\do{%
     \ifnum\value{csu@ci}>0\hspace{\csu@titlekern}\fi
     \scalebox{\csu@titlescale}[1]{\csu@ch}%
     \stepcounter{csu@ci}%
   }}%
}

% 填空线下划线生成器：文字在下划线上完美水平居中
\newcommand{\csu@ulx}[1]{\uline{\makebox[\linewidth][c]{\strut#1}}}
\newcolumntype{Y}{>{\arraybackslash}X}                     % 自定义自适应居左 X 列

% 评阅信息独立角标小框
\newcommand{\csu@gbox}[2]{%
  \setlength{\arrayrulewidth}{0.4pt}%
  \begin{tabular}{|c|c|}\hline
   \,\fangsong\wuhao #1\, & \rule{#2}{0pt}\rule[-4mm]{0pt}{11mm}\\\hline
  \end{tabular}}

%%------------------------------------------------------------------------------
%% 8. \makehead —— 首页表头组件生成
%%------------------------------------------------------------------------------
\newcommand{\makehead}{%
  \thispagestyle{fancy}%
  \setlength{\parindent}{0pt}%
  % 固定高度容器放置表头
  \noindent\parbox[t][\csu@headboxht][t]{\linewidth}{%
    % 1. 右上角评阅人及成绩角标（左右分布）
    \csu@fullrow{\makebox[\linewidth][s]{%
       \csu@gbox{评阅人}{30mm}\hfill\csu@gbox{实验成绩}{30mm}}}%
    \vspace{12mm}
    % 2. 红色“中南大学”题字 Logo
    \csu@fullrow{\makebox[\linewidth][c]{\includegraphics[width=78.7mm]{figures/csu-logo.jpeg}}}%
    \vspace{8mm}
    % 3. 主标题
    \csu@fullrow{\makebox[\linewidth][c]{\csu@bigtitle{自动化学院本科生实验报告}}}%
    \vspace{8mm}
    % 4. 课程名填空及副标题
    {\hwkai\bfseries\xiaoer
     \csu@fullrow{\makebox[\linewidth][c]{%
       \makebox[\dimexpr\linewidth-2\csu@subindent][l]{%
         \uline{\makebox[95mm][c]{\strut\@course}}\hfill
         课\hspace{0.5em}程\hspace{0.5em}实\hspace{0.5em}验\hspace{0.5em}报\hspace{0.5em}告}}}}%
    \vspace{7mm}
    % 5. 个人及时间、地点信息填写表（仿宋四号，自适应宽度下划线填满）
    {\fangsong\sihao
     \def\arraystretch{1.0}%
     \setlength{\tabcolsep}{0pt}%
     \csu@fullrow{%
       \begin{tabularx}{\linewidth}{@{}l Y l Y l Y l Y@{}}
         专业 & \csu@ulx{\@major} & 班级 & \csu@ulx{\@classno}
            & 姓名 & \csu@ulx{\@stuname} & 学号 & \csu@ulx{\@stuid}
       \end{tabularx}}%
     \vspace{5mm}
     \csu@fullrow{%
       \begin{tabularx}{\linewidth}{@{}l Y l Y l Y l Y@{}}
         预定时间\,星期 & \csu@ulx{\@planweek} & 节次 & \csu@ulx{\@plansession}
            & 实际实验时间\,星期 & \csu@ulx{\@realweek} & 节次 & \csu@ulx{\@realsession}
       \end{tabularx}}%
     \vspace{5mm}
     \csu@fullrow{%
       % 针对填写项长度差异，对“地点”列和“台号”列的 X/Y 占比进行非等宽优化分配，总比例为 1.5 + 0.5 + 1.0 + 1.0 = 4.0
       \begin{tabularx}{\linewidth}{@{}l >{\hsize=1.5\hsize\linewidth=\hsize}Y l >{\hsize=0.5\hsize\linewidth=\hsize}Y l >{\hsize=1.0\hsize\linewidth=\hsize}Y l >{\hsize=1.0\hsize\linewidth=\hsize}Y@{}}
         地点 & \csu@ulx{\@place} & 台号 & \csu@ulx{\@benchno}
            & 授课教师 & \csu@ulx{\@teacher} & 指导教师 & \csu@ulx{\@advisor}
       \end{tabularx}}%
    }%
  }% end parbox
  \par
}

%%------------------------------------------------------------------------------
%% 9. 正文内部排版环境与配置
%%------------------------------------------------------------------------------
% 紧凑型列表环境配置（配合 enumitem）
\setlist{topsep=0.3em,partopsep=0pt,itemsep=0ex plus 0.1ex,parsep=0pt,
  leftmargin=\dimexpr2em+\csu@bodyindentL\relax,           % 列表左侧完美对齐普通段落左边距
  rightmargin=\csu@bodyindentR,                             % 列表右侧完美留空，不贴边
  labelsep=0.5em}

\newcommand{\csu@tabstretch}{1.38}                         % 三线表格行距倍数

% 图表计数器及标题格式深度定制
\newcounter{labsec}
\renewcommand{\thefigure}{\arabic{labsec}-\arabic{figure}}  % 图编号格式：小节号-序号
\renewcommand{\thetable}{\arabic{labsec}-\arabic{table}}    % 表编号格式：小节号-序号
\renewcommand{\figurename}{图}
\renewcommand{\tablename}{表}
\DeclareCaptionFont{csucapfont}{\wuhao\heiti}               % 图表标题字体：五号黑体
\captionsetup{font=csucapfont,labelsep=quad,justification=centering,skip=5pt}
\captionsetup[table]{position=top}
\captionsetup[figure]{position=bottom}

%% labbody —— 实验报告正文核心环境
% \expname 在导言区安全使用 (仅存值)，由 labbody 开头自动排版
\newcommand{\csu@expname}{}
\newcommand{\setexpname}[1]{\gdef\csu@expname{#1}}
\let\expname\setexpname
\newcommand{\makeexpname}{%
  \par
  {\heiti\sanhao
   实验名称\,\uline{\makebox[124mm][c]{\strut \csu@expname}}}\par}

\newenvironment{labbody}
  {\global\csu@inbodytrue\par
   \setlength{\leftskip}{\csu@bodyindentL}%
   \setlength{\rightskip}{\csu@bodyindentR}%
   \setlength{\linewidth}{\dimexpr\textwidth-\csu@bodyindentL-\csu@bodyindentR\relax}%
   \songti\fontsize{12}{20}\selectfont%                    宋体小四号字，20pt 固定行间距
   \renewcommand{\arraystretch}{\csu@tabstretch}%
   \setlength{\parindent}{2em}%                            首行缩进 2 字符
   \setlength{\parskip}{0pt}%
   \vspace{7mm}%                                           首行距边框顶部保留约 1 行安全空间
   \makeexpname}
  {\par}

%%------------------------------------------------------------------------------
%% 10. 实验小节与标题定制命令
%%------------------------------------------------------------------------------
% 一级标题（例如：一、实验原理、目的与要求）：黑体三号字，自动步进小节号并重置图表计数器
\newcommand{\labsection}[1]{%
  \par\addvspace{12pt}%
  \stepcounter{labsec}\setcounter{figure}{0}\setcounter{table}{0}%
  {\heiti\sanhao #1}\par\addvspace{6pt}\nopagebreak}

% 二级标题（用于论文式层级，如 3.1）：黑体小四号字
\newcommand{\labsubsection}[1]{%
  \par\addvspace{8pt}%
  {\heiti\fontsize{12}{18}\selectfont #1}\par\addvspace{3pt}\nopagebreak}

\endinput

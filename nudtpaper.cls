%% Thanks TanHanLin <hanlin_tan@nudt.edu.cn> for the based architecture!
%% Thanks LiuBenYuan <liubenyuan@gmail.com> for maintainence.
%% Thanks Xue Ruini <xueruini@gmail.com> for the thuthesis class!
%% Thanks sofoot for the original NUDT paper class!

%% 
\NeedsTeXFormat{LaTeX2e}[1999/12/01]
\ProvidesClass{nudtpaper}
%[2026/06/11 v3.0 NUDT paper template]
\newif\ifismaster\ismastertrue
%\newif\ifismacos\ismacosfalse
%\DeclareOption{macos}{\ismacostrue}
\DeclareOption{master}{\ismastertrue}
\DeclareOption{doctor}{\ismasterfalse}
\newif\ifisanon\isanonfalse
\DeclareOption{anon}{\isanontrue}
\newif\ifistwoside\istwosidefalse
\DeclareOption{twoside}{\istwosidetrue}
\DeclareOption*{\PackageWarning{nudtpaper}{Unknown Option '\CurrentOption'}}
\newif\ifisttf\isttffalse
\newif\ifisotf\isotffalse
\newif\ifisfz\isfzfalse
\newif\ifisfandol\isfandolfalse
\DeclareOption{ttf}{\isttftrue}
\DeclareOption{otf}{\isotftrue}
\DeclareOption{fz}{\isfztrue}
\DeclareOption{fandol}{\isfandoltrue}
\ProcessOptions\relax
\RequirePackage{ifthen,calc}
\RequirePackage{pdfpages}
\ifistwoside
\LoadClass[a4paper,12pt,openright,twoside]{book}
\else
\LoadClass[a4paper,12pt,openany]{book}
\fi
\RequirePackage[includeheadfoot]{geometry}
\RequirePackage[center,pagestyles]{titlesec}
\RequirePackage{titletoc}
\RequirePackage{graphicx}
\RequirePackage[config]{subfig}
\RequirePackage{float}
\RequirePackage{array}
\RequirePackage{longtable}
\RequirePackage{booktabs}
\RequirePackage{multirow}
\RequirePackage{tabularx}
\RequirePackage{slashbox}
\RequirePackage[neverdecrease]{paralist}
\RequirePackage{enumitem}
\RequirePackage{xcolor}
\RequirePackage{amsmath,amssymb}
\RequirePackage[Symbolsmallscale]{upgreek}
\interdisplaylinepenalty=2500
\RequirePackage{bm}
\RequirePackage[T1]{fontenc}
\RequirePackage[amsmath,thmmarks,hyperref]{ntheorem}
\RequirePackage[CJKchecksingle,no-math]{xeCJK}
\RequirePackage{zhnumber}
\RequirePackage{indentfirst}
\RequirePackage[numbers,sort&compress,square]{natbib}
\RequirePackage[colorlinks=true,linkcolor=blue,citecolor=red,pdfborder=0 1 1]{hyperref}
\RequirePackage{datetime}
\defaultfontfeatures{Mapping=tex-text}
\xeCJKDeclareCharClass*{Default}{"0 -> "2E7F}
\xeCJKDeclareCharClass*{CJK}{"2E80 -> "FFFF}

\RequirePackage[boldfont,slantfont,CJKnumber]{xeCJK}

% 竖排字体（TTF 方式）
\setmainfont{SimSun}
\setCJKmainfont[BoldFont={STZhongsong}]{SimSun}
\setCJKfamilyfont{vert}[RawFeature={vertical}]{SimSun}

% 书脊文字：竖排 + 头朝上（与你例子一致）
\newcommand{\SpineVertHead}[1]{%
	{\CJKfamily{vert}\rotatebox{-90}{#1}}%
}

% ttf字体 (Windows)
\newcommand{\installttf}{
	%%%%   Thesis Fonts
	\setmainfont{Times New Roman}
	\setsansfont{Times New Roman}
	\setmonofont{Courier New}
	%%%% Using Office Family Fonts
	\setCJKmainfont[BoldFont={STZhongsong}]{SimSun}
	%\setCJKmainfont[BoldFont={STXihei}]{SimSong-Regular}
	
	%prior-use
	%\setCJKmainfont[BoldFont={SimSong-Bold}]{SimSong-Regular}
	%\setCJKmainfont[STSongti-SC-Regular]{SimSun}
	\setCJKsansfont{SimHei} % Hei
	%prior use
	%\setCJKsansfont{STHeitiSC-Light} % Hei
	
	\setCJKmonofont{FangSong} % Fangsong
	%prior use
	%\setCJKmonofont{STFangsong} % Fangsong
	%%%% alias
	\setCJKfamilyfont{song}{SimSun}
	%\setCJKfamilyfont{song}{SimSong-Regular}
	\setCJKfamilyfont{hei}{SimHei}
	%\setCJKfamilyfont{hei}{STHeitiSC-Light}
	\setCJKfamilyfont{fs}{FangSong} % fang-song
	%\setCJKfamilyfont{fs}{STFangsong} % fang-song
	\setCJKfamilyfont{kai}{KaiTi} % Kai
	%\setCJKfamilyfont{kai}{STKaitiSC-Regular} % Kai
	\setCJKfamilyfont{times}{Times New Roman} % times
}

% otf字体（Adobe）
\newcommand{\installotf}{
	%%%%   Thesis Fonts
	\setmainfont{Times New Roman}
	\setsansfont{Times New Roman}
	\setmonofont{Courier New}
	%%%% Using Adobe Family Fonts
	\setCJKmainfont[BoldFont={STZhongsong}]{Adobe Song Std}
	\setCJKsansfont{Adobe Heiti Std} % Hei
	\setCJKmonofont{Adobe Fangsong Std} % Fangsong
	%%%% alias
	\setCJKfamilyfont{song}{Adobe Song Std}
	\setCJKfamilyfont{hei}{Adobe Heiti Std}
	\setCJKfamilyfont{fs}{Adobe Fangsong Std} % fang-song
	\setCJKfamilyfont{kai}{Adobe Kaiti Std} % Kai
	\setCJKfamilyfont{times}{Times New Roman} % times
}

\newcommand{\installfz}{
	%%%% Thesis Fonts
	\setmainfont{Times New Roman}
	\setsansfont{Times New Roman}
	\setmonofont{Courier New}
	%%%% Using Founder Family Fonts
	\setCJKmainfont[BoldFont={FZYaSong-DB-GBK}]{FZShuSong_GB18030-Z01}
	\setCJKsansfont{FZHei-B01} % Hei
	\setCJKmonofont{FZFangSong-Z02} % fs
	%%%% alias
	\setCJKfamilyfont{song}{FZShuSong_GB18030-Z01}
	\setCJKfamilyfont{hei}{FZHei-B01}
	\setCJKfamilyfont{fs}{FZFangSong-Z02} % fang-song
	\setCJKfamilyfont{kai}{FZKai-Z03} % Kai
	\setCJKfamilyfont{times}{Times New Roman} % times
}

\newcommand{\installfandol}{
	%%%% Windows Thesis Fonts
	\setmainfont{Times New Roman}
	\setsansfont{Times New Roman}
	\setmonofont{Courier New}
	%%%% Using Fandol Family Fonts
	\setCJKmainfont{FandolSong}
	\setCJKsansfont{FandolHei} % Hei
	\setCJKmonofont{FandolFang} % fs
	%%%% alias
	\setCJKfamilyfont{song}{FandolSong}
	\setCJKfamilyfont{hei}{FandolHei}
	\setCJKfamilyfont{fs}{FandolFang} % fang-song
	\setCJKfamilyfont{kai}{FandolKai} % Kai
	\setCJKfamilyfont{times}{Times New Roman} % times
}
\IfFontExistsTF{FangSong}{%
	\newfontfamily\FSlatin{FangSong}[Ligatures=TeX]%
}{%
	\IfFontExistsTF{仿宋}{%
		\newfontfamily\FSlatin{仿宋}[Ligatures=TeX]%
	}{%
		\IfFontExistsTF{FangSong_GB2312}{%
			\newfontfamily\FSlatin{FangSong_GB2312}[Ligatures=TeX]%
		}{%
			\newfontfamily\FSlatin{STFangsong}[Ligatures=TeX]%
		}%
	}%
}

\ifisttf
\installttf
\fi

\ifisotf
\installotf
\fi

\ifisfz
\installfz
\fi

\ifisfandol
\installfandol
\fi

\newcommand{\cusong}{\bfseries}
\newcommand{\song}{\CJKfamily{song}}     % 宋体
\newcommand{\fs}{\CJKfamily{fs}}         % 仿宋体
\newcommand{\kai}{\CJKfamily{kai}}       % 楷体
\newcommand{\hei}{\CJKfamily{hei}}       % 黑体
\newcommand{\timesnr}{\CJKfamily{times}}   % times new roman
\def\songti{\song}
\def\fangsong{\fs}
\def\kaishu{\kai}
\def\heiti{\hei}
\newlength\thu@linespace
\newcommand{\thu@choosefont}[2]{%
	\setlength{\thu@linespace}{#2*\real{#1}}%
	\fontsize{#2}{\thu@linespace}\selectfont}
\def\thu@define@fontsize#1#2{%
	\expandafter\newcommand\csname #1\endcsname[1][\baselinestretch]{%
		\thu@choosefont{##1}{#2}}}
\thu@define@fontsize{chuhao}{42bp}
\thu@define@fontsize{xiaochu}{36bp}
\thu@define@fontsize{yihao}{26bp}
\thu@define@fontsize{xiaoyi}{24bp}
\thu@define@fontsize{erhao}{22bp}
\thu@define@fontsize{xiaoer}{18bp}
\thu@define@fontsize{sanhao}{16bp}
\thu@define@fontsize{xiaosan}{15bp}
\thu@define@fontsize{sihao}{14bp}
\thu@define@fontsize{banxiaosi}{13bp}
\thu@define@fontsize{xiaosi}{12bp}
\thu@define@fontsize{dawu}{11bp}
\thu@define@fontsize{wuhao}{10.5bp}
\thu@define@fontsize{xiaowu}{9bp}
\thu@define@fontsize{liuhao}{7.5bp}
\thu@define@fontsize{xiaoliu}{6.5bp}
\thu@define@fontsize{qihao}{5.5bp}
\thu@define@fontsize{bahao}{5bp}
\newcommand{\upcite}[1]{\textsuperscript{\cite{#1}}} % 上标形式引用
\newcommand{\china}{中华人民共和国}
\def\nudtpaper{\textsc{Nudt}\textsc{Paper}}
\newcommand{\pozhehao}{\kern0.2em\rule[0.8ex]{1.6em}{0.1ex}\kern0.2em}
\newcommand{\xiaopozhe}{\kern0.2em\rule[0.8ex]{0.6em}{0.1ex}\kern0.2em}
\renewcommand\contentsname{目\hspace{1em}录}
\renewcommand\listfigurename{图\hspace{1em}目\hspace{1em}录}
\renewcommand\listtablename{表\hspace{1em}目\hspace{1em}录}
\newcommand\listequationname{公式索引}
\newcommand\equationname{公式}
\renewcommand\bibname{参考文献}
\renewcommand\indexname{索引}
\renewcommand\figurename{图}
\renewcommand\tablename{表}
\renewcommand\appendixname{附录}
\def\CJK@today{\zhdigits{\the\year}年\zhnumber{\the\month}月}
\renewcommand\zhtoday{\CJK@today}
\newcommand\entoday{\monthname{}, \the\year}
\geometry{top=21mm,bottom=25.5mm,left=30mm,right=30mm}
\geometry{headheight=9mm,headsep=1mm,footskip=9mm}
\renewcommand\setheadrule[1]{%
	\ifdim#1=\z@
	\let\makeheadrule\@empty
	\else
	\def\makeheadrule{%
		\makebox[0pt][l]{\rule[.2\baselineskip]{\linewidth}{1.5pt}}%
		\rule{\linewidth}{1.5pt}}%
	\fi}
\renewpagestyle{plain}{
	\sethead{}{\raisebox{.65\baselineskip}{\songti \wuhao \ifisanon{~}\else{国防科技大学\@optionpaperclass{}学位论文}\fi}}{}%
	\setfoot{}{{\songti \wuhao 第~\thepage~页}}{}%
	\headrule%
	\footrule%
}
\setfootrule{1bp}
\renewcommand\frontmatter{%
	\if@openright\cleardoublepage\else\clearpage\fi
	\@mainmatterfalse
	\pagenumbering{Roman}
	\pagestyle{plain}}
\newcommand\midmatter{%
	\if@openright\cleardoublepage\else\clearpage\fi
	\@mainmatterfalse
	\pagenumbering{roman}
	\pagestyle{plain}}
\renewcommand\mainmatter{%
	\if@openright\cleardoublepage\else\clearpage\fi
	\@mainmattertrue
	\pagenumbering{arabic}
	\pagestyle{plain}}
\renewcommand\backmatter{%
	\if@openright\cleardoublepage\else\clearpage\fi
	\titleformat{\chapter}{\filcenter \heiti \sanhao}{附录\,\thechapter\,}{1em}{}
	\titlecontents{chapter}[0pt]{\vspace{0.25\baselineskip} \heiti \xiaosi[1.25]}
	{附录\,\thecontentslabel\quad}{}
	{\hspace{.5em}\titlerule*{.}\contentspage}
	\@mainmattertrue
	\pagestyle{plain}}
\renewcommand\cleardoublepage{\clearpage\if@openright \ifodd\c@page\else
	\newpage{}
	\thispagestyle{plain}
	\vspace*{\fill}
	\begin{center}
	\end{center}
	\vspace*{\fill}
	\clearpage\fi\fi%
}
\newcommand\cleardoublepageempty{\clearpage\if@openright \ifodd\c@page\else
	\newpage{}
	\thispagestyle{empty}
	\vspace*{\fill}
	\begin{center}
	\end{center}
	\vspace*{\fill}
	\clearpage\fi\fi%
}
\titlecontents{chapter}[0pt]{\vspace{0.25\baselineskip} \heiti \xiaosi[1.25]}
{第\zhnumber{\thecontentslabel}章\quad}{}
{\hspace{.5em}\fontspec{Times New Roman}\selectfont \titlerule*{.}\contentspage}% 确保数字格式与章标题格式一致 
\titlecontents{section}[2em]{\songti \xiaosi[1.25]}
{\thecontentslabel\quad}{}
{\hspace{.5em}\titlerule*{.}\contentspage}
\titlecontents{subsection}[4em]{\songti \xiaosi[1.25]}
{\thecontentslabel\quad}{}
{\hspace{.5em}\titlerule*{.}\contentspage}
\titlecontents{figure}[0pt]{\songti \xiaosi[1.25]}
{\makebox[3.5em][l]{图~\thecontentslabel\quad}}{}
{\hspace{.5em}\titlerule*{.}\contentspage}
\titlecontents{table}[0pt]{\songti \xiaosi[1.25]}
{\makebox[3.5em][l]{表~\thecontentslabel\quad}}{}
{\hspace{.5em}\titlerule*{.}\contentspage}
\renewcommand\chapter{\if@openright\cleardoublepage\else\clearpage\fi
	\thispagestyle{plain}%
	\global\@topnum\z@
	\@afterindentfalse
	\secdef\nudt@chapter\@schapter}
\def\nudt@chapter[#1]#2{
	\ifnum \c@secnumdepth >\m@ne
	\if@openright\cleardoublepage\else\clearpage\fi
	\phantomsection
	\if@mainmatter
	\refstepcounter{chapter}%
	\addcontentsline{toc}{chapter}%
	{\protect\numberline{\thechapter}#1}%
	\else
	\addcontentsline{toc}{chapter}{#1}%
	\fi
	\else
	\addcontentsline{toc}{chapter}{#1}%
	\fi
	\chaptermark{#1}%
	\if@twocolumn
	\@topnewpage[\@makechapterhead{#2}]%
	\else
	\@makechapterhead{#2}%
	\@afterheading
	\fi
}
\newcommand\cabstractname{摘\hspace{1em}要}
\newcommand\eabstractname{Abstract}
\newcommand\ckeywordsname{关键词}
\newcommand\ckeywords[1]{{\hei\xiaosi \ckeywordsname: } #1}
\newcommand\ekeywordsname{Key Words}
\newcommand\ekeywords[1]{\textbf{\textsf{\xiaosi \ekeywordsname: }} #1}
\newenvironment{cabstract}{%
	\chapter{\cabstractname}
	\xiaosi
	\@afterheading}
{\par\vspace{2em}\par}
\newenvironment{eabstract}{%
	\chapter{\textsf{\eabstractname}}
	\xiaosi
	\@afterheading}
{\par\vspace{2em}\par}
\newcommand{\sectionbreak}{%
	\addpenalty{-300}%
	\vspace*{0pt}%
}
\setlength{\topskip}{0pt}
\setcounter{secnumdepth}{3}
\setlength{\footnotesep}{2.2ex \@minus 2bp}
\titleformat{\chapter}{\filcenter\sf \heiti\sanhao[1.25]}{第\zhnumber{\thechapter}章\,}{1em}{}
\titleformat{\section}{\filcenter\bfseries \cusong\sihao[1.25]}{\thesection}{1em}{}
\titleformat{\subsection}{\sf \heiti\xiaosi[1.25]}{\thesubsection}{1em}{}
\titleformat{\subsubsection}{\bfseries \cusong\xiaosi[1.25]}{\thesubsubsection}{1em}{}
\titlespacing{\chapter}{0pt}{2.4ex-\topskip-\heightof{A}}{2.4ex \@minus 2bp}
\titlespacing{\section}{0pt}{2ex-\heightof{a}}{2ex \@minus 2bp}
\titlespacing{\subsection}{2em}{2ex \@minus 2bp}{2ex \@minus 2bp}
\titlespacing{\subsubsection}{2em}{1ex \@minus 2bp}{1ex \@minus 2bp}
\renewcommand\normalsize{%
	\@setfontsize\normalsize{12bp}{12.87bp}%
	\renewcommand{\baselinestretch}{1.3}%
	\setlength\abovedisplayskip{10bp \@minus 1bp}%
	\setlength\abovedisplayshortskip{10bp \@minus 1bp}%
	\setlength\belowdisplayskip{\abovedisplayskip}%
	\setlength\belowdisplayshortskip{\abovedisplayshortskip}%
}
\newlength\CJK@twochars
\def\CJKindent{%
	\settowidth\CJK@twochars{中国}%
	\parindent\CJK@twochars}
\AtBeginDocument{%
	\CJKindent\relax
	\checkparameter\relax
}
\setlength{\parskip}{0bp \@minus 1bp}
\newcommand*{\ziju}[1]{\renewcommand{\CJKglue}{\hskip #1}}
\newlength\biblabelwd
\settowidth\biblabelwd{\widthof{[999]}} % Maximum Ref Num = 999
\renewenvironment{thebibliography}[1]{%
	\chapter*{\bibname}%
	\@mkboth{\MakeUppercase\bibname}{\MakeUppercase\bibname}%
	\begin{enumerate}[label={[\arabic{enumi}]},itemsep=0pt,parsep=0pt,labelindent=\CJK@twochars,labelwidth=\biblabelwd,leftmargin=0pt,itemindent=*,align=left]
		\@openbib@code%
		\sloppy\frenchspacing%
		\clubpenalty4000%
		\widowpenalty4000%
		\interlinepenalty4000%
		\sfcode`\.\@m}
	{\def\@noitemerr
		{\@latex@warning{Empty `thebibliography' environment}}%
	\end{enumerate}\frenchspacing}
\setlength{\floatsep}{12bp}
\setlength{\intextsep}{12bp}
\setlength{\textfloatsep}{12bp}
\setlength{\@fptop}{0bp}
\setlength{\@fpsep}{12bp}
\setlength{\@fpbot}{0bp}
\renewcommand{\textfraction}{0.01}
\renewcommand{\topfraction}{0.98}
\renewcommand{\bottomfraction}{0.98}
\renewcommand{\floatpagefraction}{0.90}
\clubpenalty=5000
\widowpenalty=5000
\displaywidowpenalty=5000
\let\old@tabular\@tabular
\def\thu@tabular{\wuhao[1.25]\old@tabular}
\DeclareCaptionLabelFormat{thu}{{\wuhao[1.25]\song#1~\rmfamily #2}}
\DeclareCaptionLabelSeparator{thu}{\hspace{1em}}
\DeclareCaptionFont{thu}{\wuhao[1.25]}
\captionsetup{labelformat=thu,labelsep=thu,font=thu}
\captionsetup[table]{position=top,belowskip=0bp \@plus 2bp \@minus 2bp,aboveskip=6bp \@plus 2bp \@minus 2bp}%
\captionsetup[figure]{position=bottom,belowskip=-3bp \@plus 2bp \@minus 2bp,aboveskip=6bp \@plus 2bp \@minus 2bp}%
\captionsetup[subfloat]
{labelformat=simple,font=thu,captionskip=6bp,nearskip=6bp,farskip=0bp,topadjust=0bp}
\renewcommand{\thesubfigure}{(\alph{subfigure})}
\renewcommand{\thesubtable}{(\alph{subtable})}
\let\thu@LT@array\LT@array
\def\LT@array{\thu@LT@array}
\newenvironment{denotation}[1][2.71828cm]{
	\noindent\vskip-4bp\begin{list}{}%
		{\vskip-30bp\xiaosi[1.5]
			\renewcommand\makelabel[1]{\textbf{##1}\hfil}
			\setlength{\labelwidth}{#1} % 标签盒子宽度
			\setlength{\labelsep}{0cm} % 标签与列表文本距离
			\setlength{\itemindent}{0em} % 标签缩进量
			\setlength{\leftmargin}{\labelwidth+\labelsep+2em} % 左边界
			\setlength{\rightmargin}{0cm}
			\setlength{\parsep}{0cm} % 段落间距
			\setlength{\itemsep}{0cm} % 标签间距
			\setlength{\listparindent}{0pt} % 段落缩进量
			\setlength{\topsep}{0pt} % 标签与上文的间距
	}}{\end{list}}



\newenvironment{conclusion}{%
	\chapter*{结\hspace{1em}束\hspace{1em}语}%
	\addcontentsline{toc}{chapter}{结束语}%
	\ifisanon\color{white}\else\relax\fi%
	% \xiaosi%
	\@afterheading}
{\par\vspace{2em}\par}
\newenvironment{appinfo}[2]{%
	\chapter*{{\centering #1 \\ #2}}
	\addcontentsline{toc}{chapter}{#1\quad #2}
	\xiaosi
	\@afterheading}{
	\cleardoublepageempty
}
{\par\vspace{2em}\par}
\newenvironment{ack}{%
	\chapter*{致谢}%
	\addcontentsline{toc}{chapter}{致谢}%
	\ifisanon\color{white}\else\relax\fi%
	\xiaosi%
	\@afterheading}
{\par\vspace{2em}\par}
\newenvironment{resume}{%
	\chapter*{作者在学期间取得的学术成果}
	\addcontentsline{toc}{chapter}{作者在学期间取得的学术成果}
	\xiaosi
	\@afterheading}
{\par\vspace{2em}\par}
\newenvironment{teachers}{%
	\chapter*{公开评阅信息}
	\addcontentsline{toc}{chapter}{公开评阅信息}
	\xiaosi
	\@afterheading}
{\par\vspace{2em}\par}

\newenvironment{reviewinfo}{%
	\chapter*{评阅信息}
	\addcontentsline{toc}{chapter}{评阅信息}
	\xiaosi
	\@afterheading}
{\par\vspace{2em}\par}
\newenvironment{commiteeinfo}{%
	\chapter*{答辩委员会信息}
	\addcontentsline{toc}{chapter}{答辩委员会信息}
	\xiaosi
	\@afterheading}
{\par\vspace{2em}\par}
%\newenvironment{rexpinfo}{%
	%	\chapter*{复核专家组}
	%	\addcontentsline{toc}{chapter}{复核专家组}
	%	\xiaosi
	%	\@afterheading}
%{\par\vspace{2em}\par}


\renewtheoremstyle{nonumberplain}%
{\item[\hspace*{2em} \theorem@headerfont ##1\ \theorem@separator]}%
{\item[\hspace*{2em} \theorem@headerfont ##1\ (##3)\theorem@separator]}
\theoremstyle{nonumberplain}
\theorembodyfont{\kai\xiaosi[1.3]}
\theoremheaderfont{\hei\xiaosi[1.3]}
\theoremseparator{:\,}
\newtheorem{proof}{证明}[chapter]
\newtheorem{assumption}{假设}[chapter]

\renewtheoremstyle{plain}%
{\item[\hspace*{2em} \theorem@headerfont ##1\ ##2\theorem@separator]}%
{\item[\hspace*{2em} \theorem@headerfont ##1\ ##2\ (##3)\theorem@separator]}
\theoremstyle{plain}
\theorembodyfont{\kai\xiaosi[1.3]}
\theoremheaderfont{\hei\xiaosi[1.3]}
\theoremsymbol{}
\newtheorem{definition}{定义}[chapter]
\newtheorem{lemma}{引理}[chapter]
\newtheorem{theorem}{定理}[chapter]
\newtheorem{axiom}{公理}[chapter]
\newtheorem{corollary}{推论}[chapter]
\newtheorem{conjecture}{猜想}[chapter]
\newtheorem{proposition}{命题}[chapter]
\newtheorem{exercise}{练习}[section]
\newtheorem{example}{例}[chapter]
\newtheorem{problem}{问题}[section]
\newtheorem{remark}{注释}[section]
\def\classification#1{\def\@classification{#1}} % 中图分类号
\def\serialno#1{\def\@serialno{#1}} % 学号
\def\UDC#1{\def\@UDC{#1}} % UDC号
\def\confidentiality#1{\def\@confidentiality{#1}} % 密级
\def\title#1{\def\@title{#1}} % 中文题目
\newtoks\displaytitle
\def\author#1{\def\@author{#1}}
\def\zhdate#1{\def\@zhdate{#1}} % 中文日期
\def\subject#1{\def\@subject{#1}} % 中文学科
\def\researchfield#1{\def\@researchfield{#1}} % 中文研究方向
\def\supervisor#1{\def\@supervisor{#1}} % 导师
\def\inssupervisor#1{\def\@inssupervisor{#1}} % 行业导师
\def\cosupervisor#1{\def\@cosupervisor{#1}} % 协助指导教师
\def\papertype#1{\def\@papertype{#1}} % 工学，理学，同等学历申请工(理)学
\def\entitle#1{\def\@entitle{#1}}
\def\enauthor#1{\def\@enauthor{#1}}
\def\ensupervisor#1{\def\@ensupervisor{#1}}
\def\encosupervisor#1{\def\@encosupervisor{#1}}
\def\endate#1{\def\@endate{#1}}
\def\ensubject#1{\def\@ensubject{#1}}
\def\enpapertype#1{\def\@enpapertype{#1}} % Engineering, Science
\def\optionpaperclass#1{\def\@optionpaperclass{#1}} % paperclass
\def\optionpaperclassen#1{\def\@optionpaperclassen{#1}}
\def\optionas#1{\def\@optionas{#1}} % Supervisor
\ifismaster
\optionpaperclass{硕士}
\optionpaperclassen{Master}
\optionas{Supervisor}
\else
\optionpaperclass{博士}
\optionpaperclassen{Doctor}
\optionas{Supervisor}
\fi
\newcommand{\checkparameter}
{
	\ifthenelse{\isundefined{\@cosupervisor}}{\cosupervisor{}}{}
	\ifthenelse{\isundefined{\@encosupervisor}}{\encosupervisor{}}{}
}
\newcommand{\classlabel}[1]{%
	\makebox[2em][s]{#1}%
}
\def\maketitle{%
	\def\entry##1##2##3{%
		\multicolumn{##1}{l}{\underline{\hbox to ##2{\hfil##3\hfil}}}
	}
	\null
	\ifisanon%
	\author{}%
	\serialno{}%
	\enauthor{}%
	\supervisor{}%
	%\inssupervisor{}
	\cosupervisor{}%
	\ensupervisor{}%
	\encosupervisor{}%
	\else\relax\fi%
	\pagenumbering{alph}% not display, for print only
	\thispagestyle{empty}%
	\vspace*{-10mm}
	\begin{center}\leavevmode % 表格环境
		{\fangsong \wuhao[1.25]%
			\begin{tabular}{@{}llcll@{}}
				\makebox[2em][s]{中图}分类号  & \entry{1}{3.2cm}{\@classification} & \hspace*{4.8cm}%
				学号    & \entry{1}{3.2cm}{\@serialno}         \\[5mm]    %
				\makebox[2em][c]{\FSlatin U\hfil D\hfil C}分类号 & \entry{1}{3.2cm}{\@UDC} &            \hspace*{4.8cm}
				密级 & \entry{1}{3.2cm}{\@confidentiality}
			\end{tabular}
		}
		\par
		\vspace*{2.5cm} %插入空白
		{\heiti\sanhao \@papertype{}\@optionpaperclass{}学位论文}\\
		\vspace{9bp}
		{\fangsong\sanhao （专业学位）}\\
		\vspace{9bp}
		{\cusong\erhao[1.25] \@title \par}%
		\vspace{45bp} %从WORD中得来
		{\heiti \sihao
			\begin{tabular}{cp{8cm}c}
				\ifismaster
				\raisebox{-3.7ex}[0pt]{\makebox[3cm][s]{硕\hfill{}士\hfill{}研\hfill{}究\hfill{}生}} &
				\else
				\raisebox{-3.7ex}[0pt]{\makebox[3cm][s]{博\hfill{}士\hfill{}研\hfill{}究\hfill{}生}} &
				\fi
				{\fs \hfil\raisebox{-3.7ex}[0pt]{\@author}\hfil{}} & \\[3.2ex]
				\cline{2-2}
				\raisebox{-3.7ex}[0pt]{\makebox[3cm][s]{学\hfill{}科\hfill{}专\hfill{}业}} &
				{\fs \hfil\raisebox{-3.7ex}[0pt]{\@subject}\hfil{}} & \\[3.2ex]
				\cline{2-2}
				\raisebox{-3.7ex}[0pt]{\makebox[3cm][s]{研\hfill{}究\hfill{}方\hfill{}向}} &
				{\fs \hfil\raisebox{-3.7ex}[0pt]{\@researchfield}\hfil{}} & \\[3.2ex]
				\cline{2-2}
				\raisebox{-3.7ex}[0pt]{\makebox[3cm][s]{指\hfill{}导\hfill{}教\hfill{}师}} &
				{\fs \hfil\raisebox{-3.7ex}[0pt]{\@supervisor}\hfil{}} & \\[3.2ex]
				\cline{2-2}
				\raisebox{-3.7ex}[0pt]{\makebox[3cm][s]{行\hfill{}业\hfill{}导\hfill{}师}} &
				{\fs \hfil\raisebox{-3.7ex}[0pt]{\@inssupervisor}\hfil{}} & \\[3.2ex]
				\cline{2-2}
				\ifx\@cosupervisor\@empty\else
				\raisebox{-3.7ex}[0pt]{\makebox[3cm][s]{协\hfill{}助\hfill{}指\hfill{}导\hfill{}教\hfill{}师}} &
				{\fs \hfil\raisebox{-3.7ex}[0pt]{\@cosupervisor}\hfil{}} & \\[3.2ex]
				\cline{2-2}
				\fi
			\end{tabular}
		}
	\end{center}%
	
	\par
	\vfill
	{\centering \cusong \sanhao \ifisanon{~}\else{国防科技大学}\fi\\[0.8em]
		{\@zhdate \par}%
	}
	\vspace{1mm}
	\clearpage%
	\newpage
	\thispagestyle{empty}
	\null
	\newpage
	\thispagestyle{empty}
	
	
	\begin{center}\leavevmode
		\vfill\bfseries 
		{\bf \erhao[1.25] \@entitle \par   \vfill\vfill\vfill\vfill\vfill}
		{\bf \sanhao[1.25] %调整与word一致
			\begin{tabular}{rl}
				Candidate:\ & {{\@enauthor}}\\
				\@optionas{}:\ & {{\@ensupervisor}}\\
				\ifx\@encosupervisor\@empty\else
				Associate \@optionas{}:\ & {{\@encosupervisor}} \\
				\fi
		\end{tabular}}
		\vfill\vfill\vfill\vfill\vfill
		{\bf \sanhao[1.5] %调整与word一致
			A dissertation\\
			Submitted in partial fulfillment of the requirements\\
			for the professional degree of  \@optionpaperclassen{} {of \@enpapertype}\\
			in {\@ensubject}\\
			\makebox[\textwidth]{\ifisanon{~}\else{National University of %
					Defense Technology}\fi}\\
			\ifisanon{~}\else{Changsha, Hunan, P.\ R.\ China}\fi\\[5mm]
			~\@endate~
		}
	\end{center}\vfill
	\clearpage%
	\newpage
	\thispagestyle{empty}
	\null
	\newpage
	\thispagestyle{empty}
	
	\begin{center}\leavevmode
		\vfill
		{\cusong \sanhao 论文书脊}\\
		\vspace{24bp}
		{\textcolor{red}{\kai\sanhao (正式成文后，此页空白)}}\par
		\vfill
		% 书脊文本框：高度 19.78cm，宽度 0.77cm
		\begingroup
		\setlength{\fboxsep}{0pt}
		\setlength{\fboxrule}{0.4pt}
		\fbox{%
			\begin{minipage}[c][19.78cm][c]{0.77cm}%
				%  			\centering
				% 上半：题目
				\hfill\SpineVertHead{\@title}\hfill%
				\par
				% 中间：竖向空白（可调）
				\vspace*{7cm}
				% 下半：学校
				\hfill\SpineVertHead{国防科技大学}\hfill%
			\end{minipage}%
		}%
		\endgroup
		\vfill
	\end{center}
	
	
	\renewcommand{\baselinestretch}{1.5}%
	
	\ifisanon{~}\else{
		\clearpage%
		\newpage
		\thispagestyle{empty}
		\null
		\newpage
		\thispagestyle{empty}
		%\includepdf[pages=-,fitpaper=true]{独创性声明页.pdf} %插入扫描版独创性声明
		{\cusong \xiaoer \centering \ziju{12pt} 独创性声明 \par\vspace{0.5cm}}
		{\fangsong\xiaosi[1.8] %
			本人声明所呈交的学位论文是我本人在导师指导下进行的研究工作及取得的
			研究成果，不存在代写、剽窃、伪造等学术不端行为。尽我所知，除了文中特别加以标注和致谢的地方外，学位论文中不包含其
			他人已经发表和撰写过的研究成果，也不包含为获得国防科技大学或其它教育机
			构的学位或证书而使用过的材料。与我一同工作的同志对本研究所做的任何贡献
			均已在学位论文中作了明确的说明并表示谢意。\par
			学位论文题目：\vbox{\hbox to11cm{\hfil \the\displaytitle \hfil}
				\protect\vspace{0.6truemm}\relax
				\hrule depth0pt height0.15truemm width11cm}\par
			学位论文作者签名：\hrulefill\hrulefill\hrulefill\hrulefill\hrulefill
			\hfill 日期：\hfill\hfill 年\hfill 月 \hfill 日\hspace{1cm}\par}
		
		\vspace*{1.4cm}
		{\cusong \xiaoer \centering 版权使用授权书\par\vspace{0.5cm}}
		{\fangsong\xiaosi[1.8] %
			本人完全了解国防科技大学有关保留、使用学位论文的规定。本人授权国防
			科技大学可以保留并向国家有关部门或机构送交学位论文的印刷本、复印件和电子版，允许
			学位论文被查阅和借阅；可以将学位论文的全部或部分内容编入有关数据库进行检索，
			可以采用影印、缩印或扫描等复制手段保存、汇编学位论文。\par
			学位论文题目：\vbox{\hbox to11cm{\hfil \the\displaytitle \hfil}
				\protect\vspace{0.6truemm}\relax
				\hrule depth0pt height0.15truemm width11cm}\par
			学位论文作者签名：\hrulefill\hrulefill\hrulefill\hrulefill\hrulefill
			\hfill 日期：\hfill\hfill 年\hfill 月 \hfill 日\par
			作者指导教师签名：\hrulefill \par
			\hspace*{9em}\hrulefill\hrulefill\hrulefill\hrulefill\hrulefill
			\hfill 日期：\hfill\hfill 年\hfill 月 \hfill 日\par}
	}\fi
	
	\ifisanon{~}\else{
		\clearpage%
		\newpage
		\thispagestyle{empty}
		\null
		\newpage
		\thispagestyle{empty}
		
		% 标题
		{\cusong \xiaoer \centering 人工智能工具使用声明 \par\vspace{0.5cm}}
		
		% 正文声明内容
		{\fangsong\xiaosi[1.8] %
			本人声明所呈交学位论文 $\square$ 未使用 / $\square$ 已合理规范使用人工智能工具，符合国家相关法律法规及学校要求。学位论文中使用人工智能工具的情况已全部完整披露，并在对应内容位置进行了规范标注，不存在违法违规使用人工智能工具或隐瞒使用的行为。本人对人工智能工具生成或修改的全部内容进行了审核确认，并保留了必要的、可追溯的使用记录以备核查。违反本声明所产生的责任与后果，由本人独立承担。\par}
		
		%\vspace{0.5cm}
		
		% ================= 表格部分 =================
		\begin{center}
			% 禁用默认的行高拉伸，以便通过 \rule 精确控制高度
			\renewcommand{\arraystretch}{1.0} 
			
			% 设置总宽度为 15.38cm (2.27 + 5.02 + 4.44 + 3.65)
			% p{...} 表示固定宽度且允许自动换行的列，>{\centering\arraybackslash} 实现水平居中
			\begin{tabular}{| >{\centering\arraybackslash}p{1.4cm} 
					| >{\centering\arraybackslash}p{4.4cm} 
					| >{\centering\arraybackslash}p{4.2cm} 
					| >{\centering\arraybackslash}p{3.4cm} |}
				\hline
				
				% --- 表头行 (高度 0.96cm) ---
				% 使用 \rule[-0.5cm]{0pt}{0.96cm} 撑开行高，并通过负的深度使其垂直居中
				\rule[-0.35cm]{0pt}{0.96cm}\heiti\xiaosi\bfseries 序号 & 
				\heiti\xiaosi\bfseries 人工智能工具及版本 & 
				\heiti\xiaosi\bfseries 用途 & 
				\heiti\xiaosi\bfseries 章节范围 \\
				\hline
				
				% --- 内容行 (高度 0.9cm) ---
				\rule[-0.32cm]{0pt}{0.9cm}\songti\xiaosi 示例 1 & 
				\songti\xiaosi DeepSeek-V3.2 & 
				\songti\xiaosi 选题构思论证 & 
				\songti\xiaosi 第 1.1 节 \\
				\hline
				
				\rule[-0.32cm]{0pt}{0.9cm}\songti\xiaosi 示例 2 & 
				\songti\xiaosi DeepSeek-V2 & 
				\songti\xiaosi 研究方案设计 & 
				\songti\xiaosi 第 2 章 \\
				\hline
				
				\rule[-0.32cm]{0pt}{0.9cm}\songti\xiaosi 示例 3 & 
				\songti\xiaosi Qwen-4 & 
				\songti\xiaosi 文献资料梳理 & 
				\songti\xiaosi 第 1.2 节 \\
				\hline
				
				\rule[-0.32cm]{0pt}{0.9cm}\songti\xiaosi 示例 4 & 
				\songti\xiaosi Qwen-Max & 
				\songti\xiaosi 数据处理分析 & 
				\songti\xiaosi 第 5.1 节 \\
				\hline
				
				\rule[-0.32cm]{0pt}{0.9cm}\fangsong\xiaosi 示例 5 & 
				\songti\xiaosi 豆包 4.0 & 
				\songti\xiaosi 图表图像制作 & 
				\songti\xiaosi 第 3.1 节、4.2 节 \\
				\hline
				
				\rule[-0.32cm]{0pt}{0.9cm}\songti\xiaosi 示例 6 & 
				\songti\xiaosi 豆包 3.5 & 
				\songti\xiaosi 语言润色与格式规范 & 
				\songti\xiaosi 第 2.3 节 \\
				\hline
				
			\end{tabular}
		\end{center}
		% ==========================================
		
		\vspace{\baselineskip}
		
		% 红色提醒部分
		{\color{red}\fangsong\xiaosi[1.5] %
			提醒（正式成文后删除）：1.未使用人工智能工具的，该表格删除。2.公开版总结报告，此页应放置《人工智能工具使用声明》签字后的扫描件；双盲版总结报告，签名处留空。\par}
		
		%\vspace{\baselineskip}
		
		% 签名与日期部分
		{\fangsong\xiaosi[1.8] %
			学位论文题目：\vbox{\hbox to11cm{\hfil \the\displaytitle \hfil}
				\protect\vspace{0.6truemm}\relax
				\hrule depth0pt height0.15truemm width11cm}\par
			
			作者签名：\hrulefill\hrulefill\hrulefill\hrulefill\hrulefill
			\hfill 日期：\hfill\hfill 年\hfill 月 \hfill 日\hspace{1cm}\par}
		
	}\fi
	
	
	\normalsize % normal, 正文开始
	\def\@tabular{\wuhao[1.25]\old@tabular} % 之后表格字体使用5号
	\clearpage%
	\newpage
	\thispagestyle{empty}
	\null
	\newpage
	
	\thispagestyle{empty}
} % QED


\endinput
%%
%% End of file `nudtpaper.cls'.

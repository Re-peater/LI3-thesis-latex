# 国防科技大学学术学位博士学位论文Latex模版



# 2026.06.06 参考2026年6月学校官网论文模板更新。 


# 编译环境
推荐的编译环境如下：

+ 编译器：Texlive 2025。
+ 编辑器：Texstudio。项目主页：[https://sourceforge.net/projects/texstudio](https://sourceforge.net/projects/texstudio)。Ubuntu可以直接通过命令在线安装：`sudo apt-get install texstudio`。其他操作系统需要从项目主页下载程序。

## Texlive 的安装方法

- Texlive 官网：<https://www.tug.org/texlive/acquire-netinstall.html>
- Windows 安装程序（在线）：<http://mirror.ctan.org/systems/texlive/tlnet/install-tl-windows.exe>
- Ubuntu 可以直接通过命令在线安装：`sudo apt-get install texlive-full`
- macOS 安装方法：<http://www.tug.org/mactex/>


# 用法

+ 用texstudio打开 main.tex，设置封面相关个人信息，编译生成论文明评版。main.tex包含data目录下的chap0X.tex文件为论文的各个章节。ref/refs.bib是参考文献。注意documentclass的第一个参数为`doctor`是博士论文，而为`master`则是硕士论文：

```
\documentclass[doctor,ttf,twoside]{nudtpaper} % 第一个参数表示博士论文，第二个参数表示ttf字体，第三个参数约束每个章节以奇数页开始
```
注意：学位办对明评与盲评论文中发表的学术成果格式要求不同，详见resume.tex文件中的要求。


+ 设置封面信息时，\title中可以用双斜杠来控制封面页标题的换行位置，使得封面更加美观。\displaytitle中只填写标题纯文本，不要添加换行，否则会影响“独创性声明”页面的显示。例如：

```
\title{基于双光梳的无记忆光神经网络\\计算架构设计与验证}
\displaytitle{基于双光梳的无记忆光神经网络计算架构设计与验证}
```

# 参考文献类别
refs.bib中可用的参考文献类别有：
+ article: Article from a magazine or journal 【学术文章】
+ book: A published book   【书】
+ inbook: A part of a book (section, chapter and so on)  【书的一部分，无单独标题】
+ incollection: A part of a book having its own title        【书的一部分，有单独标题】
+ booklet: A work that is printed but have no publisher or sponsoring institution 【未出版的书】
+ conference: An article in a conference proceedings    【会议论文】
+ inproceedings: An article in a conference proceedings【会议论文集中的论文】
+ manual: Technical documentation                             【手册】
+ masterthesis: A Master’s thesis                                【硕士论文】
+ phdthesis: A PhD thesis                                           【博士论文】
+ proceedings: The same as conference                       【会议论文】
+ techreport: Report published by an institution             【技术报告】
+ unpublished: Document not formally published, with author and title  【未发表的文献】
+ misc: Something that doesn’t fit in any other type       【其他类别】

# 致谢

本模版修改自以下同学们的工作：

+ Tan Hanlin <hanlin_tan@nudt.edu.cn>: Gitee项目[https://gitee.com/tmg-nudt/nudt_thesis](https://gitee.com/tmg-nudt/nudt_thesis)
+ LiuBenYuan <liubenyuan@gmail.com>：Github项目[https://github.com/liubenyuan/nudtpaper](https://github.com/liubenyuan/nudtpaper)
+ Ruini <xueruini@gmail.com> 
+ sofoot

在此表示感谢！


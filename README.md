# 仲英学辅讲座组讲义模板

该项目是一个为西安交通大学仲英学辅讲座组设计的专业 LaTeX 讲义模板，适用于学科类讲座的讲义制作。

## 项目结构

```
zyxf_lecture_template/
├── figures/           # 封面01图片资源目录
│   ├── libary_building.png   # 封面顶部背景图
│   └── zyxf_logo.png        # 仲英学辅Logo
├── 概率论讲义-02		#使用封面02的讲义完整讲义（包含02版本的cls文件）
├── 概率论讲义-02		#使用封面02的讲义完整讲义（包含02版本的cls文件）
├── coverpage-01.png      # 封面01效果预览图
├── coverpage-02.png      # 封面02效果预览图
├── demo-01.tex           # 示例文档（类文件本身，包含完整宏定义）
└── zyxf_lecture.cls   # LaTeX 模板文件01版本

```

## 封面效果

下面是01版本的讲义模板封面：

![封面效果](coverpage-01.png)

下面是02版本讲义模板的封面：

  ![封面效果02](./coverpage-02.png)  

## 功能特点

### 封面01设计

- 使用 TikZ 绘制精美的翻折飘带效果
- 包含圆点装饰和波浪线背景
- 可自定义课程标题、副标题、主讲人信息等

### 封面02设计

- 以简约风为主
- 可自定义讲义标题、副标题、主讲人信息等

### 正文环境

| 环境名称          | 颜色 | 用途         |
| ----------------- | ---- | ------------ |
| `definitionbox` | 蓝色 | 知识点、定义 |
| `examplebox`    | 绿色 | 例题         |
| `importantbox`  | 红色 | 重点提醒     |
| `methodbox`     | 橙色 | 方法总结     |
| `cautionbox`    | 灰色 | 易错点       |
| `tipbox`        | 浅黄 | 小贴士       |
| `thinkbox`      | 细线 | 思考与拓展   |
| `exercisebox`   | 无   | 练习题       |

### 页眉页脚

- 页眉显示"仲英学辅讲座组"和课程名称
- 页脚显示页码

## 使用方法

### 编译要求

- 编译器：XeLaTeX
- 需要安装的包：ctex, tikz, graphicx, xcolor, fontspec, tcolorbox 等

### 基本结构

```latex
\documentclass{zyxf_lecture}

% 自定义封面内容
\renewcommand{\CourseTitle}{课程名称}
\renewcommand{\CoverSubtitle}{讲义副标题}
\renewcommand{\CoverPart}{讲义部分}
\renewcommand{\SpeakerName}{主讲人姓名}
\renewcommand{\CoverDate}{日期}

\begin{document}
\makecoverpage  % 生成封面
\tableofcontents  % 生成目录

\section{第一章}
\begin{definitionbox}
这是一个知识点。
\end{definitionbox}

\begin{examplebox}
这是一道例题。
\end{examplebox}

\end{document}
```

## 封面可编辑变量

| 命令               | 默认值            | 说明         |
| ------------------ | ----------------- | ------------ |
| `\CourseTitle`   | 概率论与数理统计  | 课程主标题   |
| `\CoverSubtitle` | 期末复习讲义      | 讲义副标题   |
| `\CoverPart`     | 数理统计部分      | 讲义章节说明 |
| `\BoxLineOne`    | 讲义覆盖说明第1行 | 说明框第1行  |
| `\BoxLineTwo`    | 讲义覆盖说明第2行 | 说明框第2行  |
| `\BoxLineThree`  | 讲义覆盖说明第3行 | 说明框第3行  |
| `\SpeakerName`   | xxx               | 主讲人姓名   |
| `\CoverDate`     | June 13, 2026     | 日期         |

## 模板说明

1. 封面部分完全保留自 jiangyi_cover_editable.tex 的排版样式；
2. 正文环境参考 elegantbook.cls 的 tcolorbox 彩色方框设计；
3. 目录与超链接颜色按指定方案统一设定；
4. 该模板系仲英学辅讲座组组员**朱新**和**王彬沣**同学共同完成。

## 项目地址

GitHub: [https://github.com/xinzhu-glitch/zyxf_lecture_template](https://github.com/xinzhu-glitch/zyxf_lecture_template)

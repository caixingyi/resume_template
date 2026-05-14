# 中文互联网求职简历模板

这是一个 LaTeX 中文简历模板，适合国内互联网公司校招、实习和科研求职投递。

## 文件说明

- `resume.tex`: 简历主文件，填写个人信息、教育经历、项目经历、竞赛奖项和专业技能。
- `setting.cls`: 简历样式配置，包含标题、分栏、联系方式、头像和 Logo 布局。
- `Font/`: 编译所需字体。
- `photo.png`: 原照片文件，模板默认不使用，可替换为自己的证件照。
- `tju-logo.png`: 天津大学 Logo 文件，模板默认使用，可替换为其他学校或公司标识。
- `resume.pdf`: 编译生成的 PDF 简历。

## 替换图片

模板当前使用占位图片调用:

```tex
\nameWithImages{姓名}{photo-placeholder.png}{tju-logo.png}
```

如果这两个文件不存在，PDF 会自动显示“证件照”和“LOGO”占位框。

使用真实图片时，把文件放到当前目录，然后修改为:

```tex
\nameWithImages{你的姓名}{photo.png}{logo.png}
```

也可以继续使用原来的文件名:

```tex
\nameWithImages{你的姓名}{photo.png}{tju-logo.png}
```

## 修改内容

主要编辑 `resume.tex`:

- 将顶部的姓名、手机号、邮箱、城市和求职意向改成自己的信息。
- 按实际情况替换教育经历、科研项目、实习项目、竞赛奖项和专业技能。
- 项目经历建议按“背景与目标、工作内容、结果产出”填写，并尽量写出量化结果。
- 不需要的模块可以直接删除，例如“其他信息”。

## 编译

直接使用 VS Code / LaTeX Workshop 的默认 latexmk 编译即可。本项目包含 `.latexmkrc`，会自动让 latexmk 使用 XeLaTeX。

也可以在终端手动编译:

```bash
latexmk resume.tex
```

# ImageJoiner

ImageJoiner 是一个轻量的 Windows 图片处理工具，可以通过资源管理器右键菜单中的 `发送到 / Send to` 快速完成图片拼接与格式转换。

ImageJoiner is a lightweight Windows image utility that lets you stitch images and convert formats through the Explorer `Send to` menu.

## 项目简介 | Overview

它适合这样的使用流程：

It is designed for a simple workflow:

- 在同一文件夹中选中一张或多张图片
- 右键选择 `发送到 / Send to`
- 选择需要的脚本
- 在当前文件夹中得到输出结果

- Select one or more images in a folder
- Right-click and choose `Send to`
- Pick the action you want
- Get the output files in the current folder

## 功能特性 | Features

- 支持将多张图片纵向拼接为一张长图
- 支持将多张图片横向拼接为一张长图
- 支持将选中的图片批量转换为 JPG
- 输出文件自动保存到所选图片所在目录
- 成功后自动关闭终端窗口
- 失败时保留终端窗口，方便查看报错
- 能稳定处理带空格的文件路径

- Supports vertical stitching for multiple images
- Supports horizontal stitching for multiple images
- Supports batch conversion of selected images to JPG
- Saves output files into the same folder as the selected files
- Automatically closes the terminal after success
- Keeps the terminal open on failure so errors can be inspected
- Handles paths with spaces reliably

## 脚本列表 | Included Scripts

- `join_vertical.bat`: 纵向拼接入口
- `join_horizontal.bat`: 横向拼接入口
- `join_images.ps1`: 拼接主逻辑
- `convert_to_jpg.bat`: JPG 转换入口
- `convert_to_jpg.ps1`: JPG 转换主逻辑

- `join_vertical.bat`: entry point for vertical stitching
- `join_horizontal.bat`: entry point for horizontal stitching
- `join_images.ps1`: main stitching logic
- `convert_to_jpg.bat`: entry point for JPG conversion
- `convert_to_jpg.ps1`: main JPG conversion logic

## 工作原理 | How It Works

拼接功能由两个批处理入口触发：

The stitching feature is triggered by two batch entry points:

- `join_vertical.bat`
- `join_horizontal.bat`

它们会把资源管理器传入的文件列表转交给 `join_images.ps1`，由 PowerShell 脚本调用 ImageMagick 完成：

They forward the selected file list to `join_images.ps1`, which uses ImageMagick to:

- 校验输入图片
- 统一缩放尺寸
- 在图片之间添加间距
- 按横向或纵向拼接为一张输出图

- validate input files
- resize images to a consistent width or height
- add spacing between images
- combine them into one output image

JPG 转换功能由 `convert_to_jpg.bat` 触发，并调用 `convert_to_jpg.ps1` 将所选图片批量输出为质量 `80` 的 JPG。

The JPG conversion feature is triggered by `convert_to_jpg.bat`, which calls `convert_to_jpg.ps1` to export the selected images as JPG files with quality `80`.

## 运行要求 | Requirements

- Windows
- PowerShell
- [ImageMagick](https://imagemagick.org/)

安装 ImageMagick 后，请确保终端中可以直接使用 `magick` 命令。

After installing ImageMagick, make sure the `magick` command is available in your terminal.

## 安装方法 | Installation

1. 克隆或下载本仓库。
2. 安装 ImageMagick。
3. 在 PowerShell 中确认安装成功：

1. Clone or download this repository.
2. Install ImageMagick.
3. Confirm ImageMagick is available in PowerShell:

```powershell
magick -version
```

4. 把需要使用的 `.bat` 文件复制到 Windows 的 `SendTo` 文件夹。
5. 确保对应的 `.ps1` 文件与这些 `.bat` 文件位于同一目录。

4. Copy the `.bat` files you want to use into the Windows `SendTo` folder.
5. Keep the corresponding `.ps1` files in the same directory as those `.bat` files.

可以在资源管理器地址栏输入下面的命令直接打开 `SendTo` 文件夹：

You can open the `SendTo` folder by entering this in Explorer:

```text
shell:sendto
```

推荐放置结构如下：

Recommended setup:

```text
join_vertical.bat
join_horizontal.bat
join_images.ps1
convert_to_jpg.bat
convert_to_jpg.ps1
```

## 使用方法 | Usage

### 图片拼接 | Image Stitching

1. 在 Windows 资源管理器中选中两张或以上图片。
2. 右键所选文件。
3. 点击 `发送到 / Send to`。
4. 选择以下任意一种：

1. In Windows Explorer, select two or more image files.
2. Right-click the selection.
3. Choose `Send to`.
4. Click one of the following:

- `join_vertical.bat`：纵向拼接，生成从上到下的长图
- `join_horizontal.bat`：横向拼接，生成从左到右的长图

- `join_vertical.bat`: creates a top-to-bottom stitched image
- `join_horizontal.bat`: creates a left-to-right stitched image

输出文件会保存在所选图片所在目录，文件名带时间戳，例如：

The generated file will be saved beside the selected images using a timestamped name, for example:

- `joined_vertical_YYYYMMDD_HHMMSS.png`
- `joined_horizontal_YYYYMMDD_HHMMSS.png`

### 转换为 JPG | Convert to JPG

1. 在 Windows 资源管理器中选中一张或多张图片。
2. 右键所选文件。
3. 点击 `发送到 / Send to`。
4. 选择 `convert_to_jpg.bat`。

1. In Windows Explorer, select one or more image files.
2. Right-click the selection.
3. Choose `Send to`.
4. Click `convert_to_jpg.bat`.

输出文件会保存在原图片所在目录，默认命名为：

The output files are saved next to the original images, using these names by default:

- 原文件不是 JPG 时：`原文件名.jpg`
- 原文件本身已经是 JPG 时：`原文件名_converted.jpg`

- `original-name.jpg` if the source file is not already JPG
- `original-name_converted.jpg` if the source file is already JPG

## 当前默认参数 | Current Defaults

当前 `join_images.ps1` 使用以下默认值：

The current `join_images.ps1` script uses these defaults:

- 纵向拼接时统一缩放宽度为 `1200`
- 横向拼接时统一缩放高度为 `1200`
- 图片之间的间距为 `20` 像素
- 背景色为 `white`
- 输出格式为 `png`

- Vertical mode resizes images to width `1200`
- Horizontal mode resizes images to height `1200`
- Spacing between images is `20` pixels
- Background color is `white`
- Output format is `png`

当前 `convert_to_jpg.ps1` 使用以下默认值：

The current `convert_to_jpg.ps1` script uses these defaults:

- 输出格式 `jpg`
- 质量 `80`

- Output format `jpg`
- Quality `80`

这些参数都可以直接在脚本中修改。

These values can be adjusted directly in the scripts.

## 项目结构 | Project Structure

```text
.
├─ convert_to_jpg.bat
├─ convert_to_jpg.ps1
├─ join_horizontal.bat
├─ join_images.ps1
├─ join_vertical.bat
└─ README.md
```

## 常见问题 | Troubleshooting

### 提示 `ImageMagick was not found`

请安装 ImageMagick，并确认 `magick` 已加入系统 `PATH`。

Install ImageMagick and make sure `magick` is available in your system `PATH`.

### 没有生成输出文件 | Nothing is generated

- 请确认选择的是有效图片文件
- 请确认 `.bat` 文件和对应的 `.ps1` 文件位于同一目录
- 请在 PowerShell 中运行 `magick -version` 验证 ImageMagick 是否正常可用

- Make sure the selected files are valid image files
- Make sure each `.bat` file is stored together with its corresponding `.ps1` file
- Run `magick -version` in PowerShell to verify ImageMagick is installed correctly

### PowerShell 执行策略问题 | PowerShell execution policy issues

批处理脚本使用的是：

The batch files use:

```text
-ExecutionPolicy Bypass
```

这个参数只对当前启动生效，不会永久修改系统 PowerShell 执行策略。

This applies only to the current launch and does not permanently change the system PowerShell execution policy.

## License

你可以在这里补充项目许可证，例如 MIT。

You can add your preferred license here, such as MIT.

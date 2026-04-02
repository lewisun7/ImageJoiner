# ImageJoiner

ImageJoiner 是一个轻量的 Windows 图片拼接工具，可以通过资源管理器右键菜单中的 `发送到 / Send to` 快速把多张图片拼成一张长图。

ImageJoiner is a lightweight Windows image stitching tool that lets you combine multiple images into one long image through the Explorer `Send to` menu.

## 项目简介 | Overview

它适合这样的使用流程：

It is designed for a simple workflow:

- 选中同一文件夹中的多张图片
- 右键选择 `发送到 / Send to`
- 选择横向拼接或纵向拼接
- 在当前文件夹中得到输出图片

- Select multiple images in a folder
- Right-click and choose `Send to`
- Choose horizontal or vertical join
- Get the output image in the current folder

## 功能特性 | Features

- 支持选中任意数量的图片进行拼接
- 支持纵向拼接和横向拼接
- 输出文件自动保存到所选图片所在目录
- 生成成功后自动关闭终端窗口
- 生成失败时保留终端窗口，方便查看报错
- 能稳定处理带空格的文件路径

- Supports joining any number of selected images
- Supports both vertical and horizontal output
- Saves the final image into the same folder as the selected files
- Automatically closes the terminal after success
- Keeps the terminal open on failure so errors can be inspected
- Handles paths with spaces reliably

## 工作原理 | How It Works

项目包含两个批处理入口：

The project includes two batch entry points:

- `join_vertical.bat`
- `join_horizontal.bat`

这两个脚本会把资源管理器传入的文件列表转交给 `join_images.ps1`。随后由 PowerShell 脚本调用 ImageMagick 来完成：

Both scripts forward the selected file list to `join_images.ps1`, which uses ImageMagick to:

- 校验输入图片
- 统一缩放尺寸
- 在图片之间添加间距
- 按横向或纵向拼接为一张输出图

- validate input files
- resize images to a consistent width or height
- add spacing between images
- combine them into one output image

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

4. 把 `join_vertical.bat` 和 `join_horizontal.bat` 复制到 Windows 的 `SendTo` 文件夹。
5. 确保 `join_images.ps1` 与这两个 `.bat` 文件位于同一目录。

4. Copy `join_vertical.bat` and `join_horizontal.bat` into the Windows `SendTo` folder.
5. Keep `join_images.ps1` in the same directory as the two `.bat` files.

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
```

## 使用方法 | Usage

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

## 当前默认参数 | Current Defaults

当前 `join_images.ps1` 中使用以下默认值：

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

这些参数都可以直接在 `join_images.ps1` 中修改。

These values can be adjusted directly in `join_images.ps1`.

## 项目结构 | Project Structure

```text
.
├─ join_horizontal.bat
├─ join_vertical.bat
├─ join_images.ps1
└─ README.md
```

## 常见问题 | Troubleshooting

### 提示 `ImageMagick was not found`

请安装 ImageMagick，并确认 `magick` 已加入系统 `PATH`。

Install ImageMagick and make sure `magick` is available in your system `PATH`.

### 没有生成输出图片 | Nothing is generated

- 请确认至少选中了两张有效图片
- 请确认两个 `.bat` 文件和 `join_images.ps1` 位于同一目录
- 请在 PowerShell 中运行 `magick -version` 验证 ImageMagick 是否正常可用

- Make sure at least two valid image files were selected
- Make sure the batch files and `join_images.ps1` are in the same folder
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

# CW04 成果包 — 开箱即用版

这是 03CIT4057 Classwork 04（Flask 虚拟环境实验）的现成成果。

## 这个包里有什么

- `app.py` — 已经写好的 Flask 程序（含 `/` 和 `/hello/<name>` 两个路由）
- `requirements.txt` — 依赖清单（Flask）
- `SETUP_AND_RUN.bat` — 一键脚本：自动建虚拟环境、装 Flask、启动服务器、打开浏览器
- `README.md` — 本说明

## 怎么用（最简单，推荐）

1. 把整个 `cw04-final` 文件夹复制到你自己的电脑（Windows）任意位置。
2. 双击 `SETUP_AND_RUN.bat`。
3. 它会自动依次完成：
   - 检测 Python（`py -3`，你电脑上是 3.9.13，可用）
   - 创建 `.venv` 虚拟环境
   - 升级 pip
   - 安装 Flask
   - 启动服务器并自动打开浏览器 `http://127.0.0.1:5000/`
4. 浏览器再访问一次 `http://127.0.0.1:5000/hello/VSCode`，应看到：
   `Hello there, VSCode! It's <当前日期时间>`
5. 想停服务器：在那个黑色窗口按 `Ctrl+C`。

> 脚本用 Windows 自带的 `cmd` 批处理运行，**不经过 Git Bash**，所以你之前遇到的
> `bash: py: command not found` 和粘贴乱码 `[200~` 问题都不会再出现。

## 如果脚本报错

- **"Python not found"**：说明 Python 没加到 PATH。先确认 `py -3 --version` 能显示版本号。
- **pip 装 Flask 卡住 / 超时**：网络问题。学校网不行就换手机热点，或配置国内镜像源：
  ```
  ".venv\Scripts\pip.exe" install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple
  ```
- **端口 5000 被占用**：关掉其他占用 5000 端口的程序再跑。

## 关于作业本身（重要）

Canvas 上这项作业的提交标注为 **"Not required"（无需提交）**，它是**上机操作练习**，
老师看的是你有没有按 worksheet 完成每一步，而不是收一个文件。所以：

- 运行成功 = 你已经完成了 worksheet 的第 1–8 步（环境、装包、运行、看结果）。
- 第 9–17 步是 **VS Code 调试器练习**，必须本人在 VS Code 里手动做（下断断点、单步、看变量），
  这部分没法用脚本代替，但也不难 —— 详细步骤见 `cw04-reference/STEPS.md`。

## 调试步骤速查（第 9–17 步）

1. 在 VS Code 打开本文件夹（`code .`），打开 `app.py`。
2. 在 `hello_there` 函数第一行 `now = datetime.now()` 的行号左侧点一下，出现红点（断点）。
3. 左侧点 Run and Debug（Ctrl+Shift+D）→ 点绿色运行按钮（F5），选 Flask 配置。
4. 浏览器访问 `http://127.0.0.1:5000/hello/VSCode`，程序在断点处暂停。
5. 看左侧 Variables 面板：能找到 `now` 和 `name`（值为 VSCode）。
6. 打开 Debug Console，输入 `now.strftime("%A, %d %B, %Y at %X")` 回车，能看到格式化日期。
7. 按 F5 继续，浏览器显示带日期时间的问候语。

做完这些，整个实验就完成了。

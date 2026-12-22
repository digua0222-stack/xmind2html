# xmind2html

把 `.xmind` 思维导图变成**可编辑的网页脑图** —— 单文件、零依赖、纯浏览器本地解析，文件不上传。

**在线试用**：https://digua0222-stack.github.io/xmind2html/

## 快速开始（无需 Python）

**双击打开 `index.html`（或直接访问上面的在线地址），把 .xmind 文件拖进去，即可查看和编辑。**

也可以点页面上的「选择 .xmind 文件」按钮。编辑完成后点「导出 HTML」，得到一个内嵌数据、可直接分发的独立页面；点「导出 Markdown」可导出 Markdown 大纲。想从零画一张脑图，点欢迎页的「新建 XMind」图标即可创建空白脑图（根节点「中心主题」）并直接进入编辑态，支持全部增删改、拖拽移动、撤销重做；编辑完成后用「另存为」保存为 .xmind 文件，或「导出 HTML」分发、「导出 Markdown」导出大纲。

一键启动（macOS / Linux）：

```bash
./start.sh        # 在默认浏览器中打开本工具
```

## 功能

- **拖拽导入**：把 .xmind 文件拖入窗口任意位置即可打开（拖入时有全屏高亮提示）
- **XMind 风格横向脑图**：贝塞尔曲线连接、分支自动配色（8 色循环）、节点折叠、30%–200% 缩放，按住空白处上下左右自由拖拽平移视图（单节点、任意缩放级别都可拖动），「归位」一键回到视角原点
- **深色主题默认**：可一键切换浅色，主题选择本地记忆
- **增删改**：
  - 添加子节点 / 同级节点、双击或 `F2` 重命名、编辑备注、删除（含子树确认）
  - 快捷键：`Tab` / `Insert` 加子节点、`Enter` 加同级、`Delete` 删除、`F2` 重命名
  - 选中节点后点「配色」自定义节点背景色（再次点击可恢复默认），点「字色」自定义字体颜色；取色器默认取当前实际渲染色，便于微调；颜色随 .xmind 另存为（`svg:fill` / `fo:color`）和 HTML 导出保留，撤销/重做全程可用
  - 文字编辑态点击空白处 = 提交文字并退出编辑；只有空闲状态点击空白才进入拖拽平移
  - 撤销 / 重做（`Ctrl+Z` / `Ctrl+Y`）
- **节点拖拽移动**：拖到目标中间成为其子节点，拖到上/下缘插为前/后同级（禁止拖入自己的子树）
- **持久化**：每次启动都回到主页，不自动恢复上次会话；分发出去的文档页编辑自动保存到浏览器 localStorage，刷新不丢；「重置」可还原
- **另存为 / 导出**：「另存为」把当前脑图保存为标准 .xmind 文件（含备注、多画布，支持的浏览器可自选保存位置，否则自动下载）；也可导出独立 HTML 分发，或一键导出 Markdown 大纲（根节点为 `#` 标题，分支为缩进列表，备注一并保留）
- **双格式兼容**：同时支持新版 XMind（`content.json`）与旧版 XMind（`content.xml`），备注（notes）一并解析
- **多画布支持**：XMind 文件含多个画布（sheet）时自动生成标签页切换

## 命令行转换（可选）

CLI 的作用是**预装数据**：生成一个打开即是目标脑图的独立页面，适合批量转换或归档。

```bash
# 输出与输入同目录同名的 .html
python xmind2html.py 导图.xmind

# 指定输出路径 / 覆盖页面标题
python xmind2html.py 导图.xmind -o output.html
python xmind2html.py 导图.xmind --title "我的导图"

# 输出 Markdown 大纲：按 .md 扩展名识别，或用 -f md 显式指定
python xmind2html.py 导图.xmind -o output.md
python xmind2html.py 导图.xmind -f md
```

CLI 以同目录的 `index.html` 为模板注入数据，生成的页面与应用本体完全一致，两者不会走岔。

## 作为库调用

```python
from xmind2html import convert, parse_xmind

convert("导图.xmind", "导图.html")

data = parse_xmind("导图.xmind")   # {'sheets': [{'title': ..., 'root': {...}}]}
```

## 文件结构

```
index.html        # 应用本体：双击打开，拖入 .xmind 即用
start.sh          # 一键启动：在默认浏览器中打开 index.html
xmind2html.py     # CLI：预装数据生成分发页（复用 index.html 模板），支持导出 Markdown
examples/         # 示例 .xmind 及 CLI 转换结果
```

## 运行测试

```bash
python xmind2html.py examples/起名流程优化.xmind -o examples/起名流程优化.html
```

## License

MIT

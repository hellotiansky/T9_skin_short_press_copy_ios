# T9_skin_Short_press_ios

元书输入法（Hamster3）的 T9 九键皮肤，包含 T9 拼音、数字、26 键英文三种键盘，提供浅色 / 深色两套主题，适配 iPhone 竖屏与横屏。

![键盘效果预览](demo.png)

## 整体设计

- **三种键盘总高度一致**：T9 拼音、数字、26 键都使用同一套顶部区域（预编辑区 + 拼音音节栏 + 候选词栏），总高度竖屏 **319**、横屏 **263**。键盘之间切换时高度不变，没有落差感，连续来回切换也不卡顿；在 T9 打字中切到其他键盘，候选词仍显示在候选栏里，不会叠到按键上。
- **顶部区域**（从上到下）：

  | 区域 | 高度 |
  |---|---|
  | 预编辑区（显示输入码） | 25 |
  | 拼音音节栏 | 36 |
  | 分隔线 | 0.5 |
  | 间隔 | 1.5 |
  | 横向候选词栏 | 40 |
  | **工具栏合计** | **78** |

- **按键区**：竖屏 216、横屏 160。
- **展开候选不跳动**：点候选词栏右侧的 `›` 展开纵向候选时，顶部拼音音节栏与常态使用完全相同的行高和位置，展开 / 收起时音节栏不会被压缩或跳动（与 iOS 原生输入法一致）。
- **手势约定**：按键正上方的灰色小字 = 上滑，正下方的灰色小字 = 下滑，中间大字 = 点击。T9 拼音键盘与 26 键英文键盘统一遵循这一约定；上滑多为数字和位置偏高的符号（`"` `'`），下滑多为位置偏低的标点（`,` `;` `_`）。
- **编辑操作**：九键、数字键盘、26 键常态顶部工具栏提供键盘菜单、行首、Tab、常用语、粘贴、换行、行尾、收起键盘 8 个图标（见九键「候选栏」一节）；清空 / 撤销在删除键上滑 / 下滑。九键 `2`–`9`、26 键字母键不再用下滑做编辑操作。
- **配色**：浅色模式字母键白色、功能键灰色；深色模式字母键深灰、功能键更深的灰；回车蓝色为 `#007AFF`（浅色）/ `#0A84FF`（深色）。

## T9 拼音键盘

### 竖屏布局（4 行 × 5 列）

| 左列 | 第 2 列 | 第 3、4 列 | 右列 |
|---|---|---|---|
| `123` | `1` | `2` `3` | 退格 |
| `#@¥` | `4` | `5` `6` | `^_^`/`重输` |
| `ABC`（占 2 行） | `7` | `8` `9` | 回车（占 2 行） |
| ↑ | `0` | 空格（占 2 列） | ↑ |

- `123` 切数字键盘，`#@¥` 切符号键盘，`ABC` 切 26 键英文键盘。

### 横屏布局

- 键盘分为左右两半，中间留白。
- **左半区**：纵向符号列 + 纵向候选列表。
- **右半区**：
  - 左侧：纵向符号列 + `#@¥`
  - 中间：`1`–`9` 三行，底行为 `123` / 空格 / `ABC`
  - 右侧：退格 / `^_^`/`重输` / `0` / 回车

### 按键说明

- **`1` 键**：键面中间显示整组符号 `，。？#`（全角，字号单独缩小为 13，比两侧功能键更小，让 4 个字符更紧凑），正上方显示 `1`，正下方显示 `。`（九键里唯一有下滑的按键）；长按会弹出一个小网格，可选 `，` `。` `？` `#` 四个符号——手指按住不移动松开还是输入逗号，拖到其他格子松开就输入那个符号
  - 常态：点击输入 `，`（键面显示的是整组符号 `，。？#`，实际点击仍只输入逗号），上滑输入 `1`，下滑输入 `。`
  - 打字中（有预编辑）：键面变为「分隔」，点击用于 T9 分词
- **`2`–`9` 键**：键面中间显示字母组（`ABC`、`DEF`…），正上方显示数字；点击输入拼音编码，上滑直接输入对应数字，不设下滑（原来的 Tab / 换行 / 行首 / 行尾已移到顶部工具栏，全选 / 复制 / 粘贴 / 剪切已去掉）
- **`0` 键**：白色字母键底色；上滑输入 `0`
- **空格**：打字中键面显示「选定」，点击上屏首选；上滑为「次选上屏」
- **退格**：长按连续删除；上滑「清空」输入框里的全部文字，下滑「撤销」上一步编辑（如误清空）。键面只保留删除图标、不显示「清空」「撤销」角标；滑动时会弹出气泡，上滑显示「清空」、下滑显示「撤销」（点按不弹气泡）。26 键、数字键盘的删除键也支持同样的上滑清空 / 下滑撤销（键面不显示提示，滑动时弹气泡）
- **`^_^`/`重输`**：常态下是 Emoji 功能键，键面与苹果原生九键一样显示颜文字 `^_^`，点击打开表情键盘；一旦进入拼音预编辑状态（已有未上屏的拼音），自动切换为「重输」功能，点击清空当前拼音输入，键面同步变回文字「重输」
- **回车**
  - 文字随输入框类型显示（换行 / 发送 / 前往 / 搜索 / 完成…），打字中自动显示「确定」；上滑输入换行
  - 浅色模式：输入框有内容（含未上屏的拼音）且不是「换行」类型时显示蓝色，删空后立即恢复灰色；备忘录等换行类型输入框始终灰色
  - 深色模式：始终为灰色，只保留动态文字
  - 微信聊天框、Safari 搜索栏等要求「空框禁用回车」的输入框为空时，回车变灰、文字变淡且不可点击（上滑换行也一并失效），与系统键盘一致

### 候选栏
- **纵向候选展开态**：与原生九键一致，候选词每一行都和横向候选词行等高（40pt），第一行正好落在横向候选词行的位置，展开 / 收起时第一行不会变高；右侧只保留一个「收回」键（向上箭头 `chevron.up`，字号 17），位置、宽度与横向候选栏的展开键相同、无底色，下方留空。横向候选栏的展开键也改为与原生一致的向下箭头 `chevron.down`；展开键左侧有一条竖向细分隔线，收回键左侧没有（与原生一致）。

- **常态工具栏**：只在常态（未打字、还没有候选）显示，位于分隔线下方、紧贴按键区的一行（40pt），8 个图标等宽排列（每个占 1/8），背景用工具栏底色（几乎透明），图标字号 17pt（比按键文字略小，不抢按键的视觉重心）。一旦打字出现候选，或展开成纵向候选列表，工具栏会被候选盖住，不遮挡拼音栏和候选词。数字键盘、26 键使用同一套工具栏（不显示分隔线），三种键盘切换时顶部一致。

| 图标 | 功能 | 动作 | SF Symbol |
|---|---|---|---|
| 键盘菜单 | 打开元书内置「键盘菜单」 | `#keyboardMenu` | `circle.grid.3x3` |
| 行首 | 光标移到行首 | `#行首` | `arrow.left.to.line` |
| Tab | 输入 Tab | `tab` | `increase.indent` |
| 常用语 | 打开常用语面板（与键盘菜单里的「常用语」相同） | `#showPhraseView` | `doc.plaintext` |
| 粘贴 | 粘贴剪贴板内容 | `#paste` | `arrow.down.doc.fill` |
| 换行 | 输入换行 | `#换行` | `return.left` |
| 行尾 | 光标移到行尾 | `#行尾` | `arrow.right.to.line` |
| 收起键盘 | 收起键盘 | `dismissKeyboard` | `keyboard.chevron.compact.down` |

  中间 6 个图标按下会弹出文字气泡（数字键盘除外），键盘菜单、收起键盘点按不弹气泡；键盘菜单、收起键盘图标在格内略靠两侧（`center.x` 0.48 / 0.52），距键盘边缘与改版前相同。

分隔线颜色取自 iOS 17.6 原生九键截图实测：浅色 `#8C8C8C`，深色为 70% 不透明的黑色（`#000000B3`），粗细 1 像素。数字键盘、26 键常态不显示分隔线。
- **拼音音节栏**：输入时显示 `mi ni m n o …` 等音节，点击可筛选候选词
- **横向候选词栏**：右侧 `›` 按钮展开纵向候选
- **纵向候选**：竖屏 6 行、横屏 5 行，每行 40pt，最多 6 列；顶部仍保留拼音音节栏，可继续点选音节

## 数字键盘

### 竖屏布局

| 左列 | 第 2 列 | 第 3 列 | 第 4 列 | 右列 |
|---|---|---|---|---|
| `拼音` | `1` | `2` | `3` | 退格 |
| 数字符号列表（占 3 行） | `4` | `5` | `6` | `.` |
| ↑ | `7` | `8` | `9` | `=` |
| ↑ | `#@¥` | `0` | 空格 | 回车 |

- **横屏**：左半区为上述数字键盘，右半区为分类符号面板。
- `拼音` 切回 T9 拼音键盘，`#@¥` 切符号键盘。
- **顶部工具栏**：常态显示与九键相同的 8 个图标（不显示分隔线），按下不弹气泡（元书在数字键盘上显示工具栏气泡时整块键盘区会变空白）。
- `.` 上滑输入 `,`；`=` 上滑输入 `+`。
- **回车**：与 T9 拼音键盘规则相同（见上文「回车」）——浅色模式有内容且非换行类型时变蓝，深色模式始终灰色，空框禁用。

## 26 键英文键盘

### 布局

- 第 1–3 行为标准 QWERTY，第 3 行两侧为 `⇧` 和退格。
- 底行：`拼音`（切回 T9 拼音键盘）/ `#@¥`（切符号键盘）/ 空格 / `.`（英文句点，无上下滑）/ 回车。
- 不提供切数字键盘的按键；英文逗号用 `j` 上滑输入。
- 顶部有一行**工具栏**（见下一节），与九键相同。

### 上下滑

键面正上方的小字是上滑内容，正下方的小字是下滑内容（布局移植自 T9_i2Nine）。

| 按键 | 上滑 | 下滑 | 按键 | 上滑 | 下滑 |
|---|---|---|---|---|---|
| `q` | `1` | — | `z` | `*` | — |
| `w`–`i` | `2`–`8` | — | `x` | `&` | — |
| `o` | `9` | — | `c` | `(` | — |
| `p` | `0` | — | `v` | `)` | — |
| `a` | `#` | — | `b` | `[` | — |
| `s` | `@` | — | `n` | `]` | — |
| `d` | `:` | — | `m` | `;` | — |
| `f` | `-` | — | `.` | — | — |
| `g` | `_` | — | 空格 | 次选上屏 | — |
| `h` | `'` | — | | | |
| `j` | `,` | — | | | |
| `k` | `/` | — | | | |
| `l` | `\` | — | | | |

- **退格**：上滑「清空」输入框全部文字，下滑「撤销」上一步编辑（与九键删除键相同）；为保持键面简洁，键上只保留删除图标，不显示「清空」「撤销」角标；滑动时会弹出气泡，上滑显示「清空」、下滑显示「撤销」（点按不弹气泡）。
- 输入字符的上下滑会弹出对应的气泡；`z`/`x`/`c`/`v`/`b`/`n`/`m` 上滑的符号也会弹气泡。
- `q`（行首）、`o`（Tab）、`p`（行尾）原来挂在下滑手势上的编辑操作，以及 `z`/`x`/`c`/`v`/`b`/`n`/`m` 原来下滑的撤销 / 剪切 / 复制 / 粘贴 / 全选 / 清空 / 换行，已不再支持下滑；行首 / Tab / 换行 / 行尾在顶部工具栏（见下一节）。

### 26 键顶部工具栏

与九键常态工具栏完全相同（见「T9 拼音键盘 › 候选栏 › 常态工具栏」），只是 26 键不显示分隔线。8 个图标放在分隔线位置下方、紧贴字母区的一行，复用候选词栏的高度，与九键 / 数字键盘总高度一致，切换时不跳动。原来的全选 / 剪切 / 复制 / 粘贴 / 清空 / 撤销图标已去掉（清空 / 撤销仍可用删除键上滑 / 下滑），图标背景也由键帽色块改为工具栏底色，与九键一致。

### 回车

与 T9 拼音键盘、数字键盘共用同一套规则（`BasicStyle.newEnterButtonStateParams`）：

- 文字随输入框类型显示（换行 / 发送 / 前往 / 搜索 / 完成…），打字中自动显示「确定」；上滑输入换行
- 浅色模式：输入框有内容（26 键直接上屏的字母同样算）且不是「换行」类型时显示蓝色，删空后立即恢复灰色；备忘录等换行类型输入框始终灰色
- 深色模式：始终为灰色，只保留动态文字
- 微信聊天框、Safari 搜索栏等要求「空框禁用回车」的输入框为空时，回车变灰、文字变淡且不可点击（上滑换行也一并失效），与系统键盘一致

## 安装

1. 在 [Releases](../../releases) 下载最新的 `T9_skin_Short_press_ios.cskin`
2. 把文件传到 iPhone，用「元书输入法」打开即可导入
3. 在元书「键盘皮肤」中选择本皮肤
4. 输入方案选择「中文九键」

## 环境要求

- 支持皮肤 **Schema v2** 的元书版本（本皮肤已在 `config.yaml` 声明 `schemaVersion: 2`，回车用到 v2 的 `hasText` / `returnKeyEnabled` 条件）
- RIME「中文九键」方案（雾凇拼音自带的「中文九键」即可）
- 拼音音节栏（`t9HorizontalSymbols`）需要较新版本的元书（TestFlight ≥ 639）

## 已知限制

- 拼音音节栏的音节间距、字号由元书内部决定。皮肤里的 `interCellSpacing`、`maxColumns`、单元格 `insets`、字号等设置实测均不生效，目前无法调整。
- 回车蓝色提醒只在浅色模式生效（深色模式按设计保持灰色）。
- 工具栏按钮使用元书快捷指令（`#keyboardMenu` `#行首` `#行尾` `#换行` `#showPhraseView` `#paste`），需要较新版本的元书；常用语需要在系统设置里给元书开启「完全访问」。
- **撤销**依赖当前 App 自身的撤销记录：备忘录、信息等系统 App 一般可用，部分 App（某些网页输入框、微信等）可能不支持或只能撤回一部分。
- 九键、数字键盘和 26 键的行首 / 行尾 / Tab / 换行都改为顶部工具栏图标触发，九键 `2`–`9`、26 键字母键的下滑上不再绑定编辑操作；全选 / 剪切 / 复制 / 粘贴不再提供（可用系统的长按文本菜单）。

## 目录结构

```
T9_skin_Short_press_ios/
├── config.yaml              # 三类键盘（pinyin / alphabetic / numeric）的竖屏与横屏文件映射
├── demo.png                 # 预览图
├── README.md
├── light/                   # 浅色主题，6 个键盘 yaml（由 jsonnet 生成）
├── dark/                    # 深色主题，6 个键盘 yaml（由 jsonnet 生成）
├── jsonnet/                 # 皮肤源码
├── skills/                  # 皮肤制作技能说明（不参与运行，引用的参考资料未随仓库提供）
├── .github/workflows/       # 自动编译与发布
└── .gitignore               # 忽略本地打包的 *.cskin
```

符号键盘使用元书内置的符号键盘，本皮肤没有单独定义。

## 二次开发

`light/`、`dark/` 和 `config.yaml` 都由 `jsonnet/` 源码生成，**请修改源码，不要直接改 yaml**：

```bash
jsonnet -m . jsonnet/main.jsonnet
```

### 源码文件

| 文件 | 内容 |
|---|---|
| `jsonnet/main.jsonnet` | 编译入口，输出 `config.yaml` 和 12 个键盘 yaml |
| `jsonnet/Components/PinyinPortrait.libsonnet` / `PinyinLandscape.libsonnet` | T9 拼音键盘（竖屏 / 横屏） |
| `jsonnet/Components/NumericPortrait.libsonnet` / `NumericLandscape.libsonnet` | 数字键盘（竖屏 / 横屏） |
| `jsonnet/Components/AlphabeticKeyboard.libsonnet` | 26 键英文键盘 |
| `jsonnet/Components/Toolbar.libsonnet` | 顶部工具栏：拼音音节栏、横向 / 纵向候选；九键、数字键盘、26 键共用的常态工具栏（`toolbarLayout` / `toolbarButtons`，8 个图标） |
| `jsonnet/Components/Preedit.libsonnet` | 预编辑区 |
| `jsonnet/Components/BasicStyle.libsonnet` | 按键背景、前景等公共样式；回车规则 `newEnterButtonStateParams`；`newStateOverrides` 把按键参数转换成 v2 的 `uppercased` / `capsLocked` / `preediting` 改写块 |
| `jsonnet/Constants/Keyboard.libsonnet` | 按键定义：点击 / 上滑 / 下滑动作、下滑提示文字、键盘高度 |
| `jsonnet/Constants/` 其余文件 | 颜色、字体 |

### 常用调整项

- **顶部区域行高**：`Toolbar.libsonnet` 的 `t9PinyinBarMetrics`（音节栏 36、分隔线 0.5、间隔 1.5、候选词栏 40）。工具栏高度自动等于各行之和，常态与展开态同时生效。
- **按键区高度**：`Constants/Keyboard.libsonnet` 的 `keyboard.height`（竖屏 216、横屏 160）。
- **26 键开关**（`AlphabeticKeyboard.libsonnet` 顶部）：
  - `matchT9Height`（默认 `true`）：26 键使用与 T9 相同的顶部区域，保持三种键盘等高。设为 `false` 会让切换时高度变化，连续切换可能卡顿。
- **回车颜色 / 禁用**：`BasicStyle.libsonnet` 的 `newEnterButtonStateParams`，三种键盘共用。
  - `enterBlueReturnKeyTypes`：哪些回车类型在有内容时变蓝，默认除 `0`（换行）外全部；`returnKeyType` 数字含义见元书 v2 文档的对照表。
  - 深色模式不变蓝由 `isDark` 判断；空框禁用规则必须放在 `states` 最后（v2 中后面的规则覆盖前面的）。
  - 禁用时的文字颜色是 `enterButtonDisabledForegroundStyle`（`labelColor.tertiary`）。
- **按键的状态写法（Schema v2）**：`Constants/Keyboard.libsonnet` 里仍用 `uppercasedStateAction`、`preeditStateAction`、`preeditStateForegroundStyle`、`preeditStateBackgroundStyle` 这些参数名，也可以直接写 `preediting: { ... }`；生成时由 `BasicStyle.newStateOverrides` 统一转换成 v2 的改写块。不要再使用 v1 的 `notification` / 条件样式数组，v2 不会读取。
- **上下滑功能**：都在 `Constants/Keyboard.libsonnet` 的按键定义里修改，键面角标会自动跟着变。
  - `swipeUpAction` / `swipeDownAction`：上滑 / 下滑动作。输入字符用 `{ symbol: 'x' }`，编辑操作用 `{ shortcut: '#copy' }` 这类快捷指令。
  - `swipeDownText`（26 键还支持 `swipeUpText`）：快捷指令没有可显示的字符，用它指定角标文字，如 `'撤销'`。
  - `swipeDownSystemImageName`（可选）：下方角标改用 SF Symbols 图标代替文字，如 `'arrow.right.to.line'`（⇥）。目前九键只有 `1` 键有下滑提示（`。`）；`1` 键另有长按符号网格，见下文「`1` 键长按符号网格」。
  - 九键和数字键盘删除键的上下滑在 `t9BackspaceButton`；26 键的删除键使用 `backspaceButton`；26 键在 `AlphabeticKeyboard.libsonnet` 生成删除键时额外合并 `swipeUpAction` / `swipeDownAction`（不加 `swipeUpText` / `swipeDownText`，所以没有键面角标），并另外挂一个 `backspaceButtonHintStyle` 用于滑动气泡（底色放在滑动前景数组里，点按不弹气泡）；九键、数字键盘的气泡写法相同。
- **常态工具栏图标**（九键、数字键盘、26 键共用，`Toolbar.libsonnet` 的 `toolbarFunctionIcons` / `newToolbarButtons`）：
  - `toolbarFunctionIcons`：中间 6 个图标（行首、Tab、常用语、粘贴、换行、行尾），每项包含按钮名、`systemImageName`（图标，也可改写 `text` 显示文字）、`action`、`hintText`（按下气泡文字）；调整顺序、图标、文字都在这个数组里改。
  - 字号：图标 `toolbarIconFontSize`（17）、文字 `toolbarTextFontSize`（15）。
  - `newToolbarButtons(isDark, withHint)`：`withHint` 为 false 时不生成按下气泡，数字键盘用 false。
  - 两端的键盘菜单 `t9SettingsButton`（`#keyboardMenu`）和收起键盘 `t9DismissButton`（`dismissKeyboard`）在 `newToolbarButtons` 里单独定义，不弹气泡；图标 `center.x` 0.48 / 0.52。
  - 每个图标宽度 `toolbarIconWidth`（1/8）；增减图标时记得一起改这个比例。
  - 九键（`PinyinPortrait` / `PinyinLandscape`）、数字键盘（`NumericPortrait` / `NumericLandscape`）、26 键（`AlphabeticKeyboard`）的 `new()` 里用 `toolbar.toolbarLayout(…)` 和 `toolbar.toolbarButtons(…)` 叠加。
  - **重要**：图标必须放在 `toolbarLayout` 里，不能放在 `horizontalCandidatesLayout`，后者只有真的出现候选字时才会显示。
- **T9 角标位置**：`PinyinPortrait.libsonnet` / `PinyinLandscape.libsonnet` 顶部的 `topBadgeLabelUpParams`（上方数字）和 `bottomLabelDownParams`（下方提示）。竖屏 `y` 为 0.2 / 0.8，横屏为 0.18 / 0.82；`y` 越小越靠上。
- **`1` 键长按符号网格**：元书官方字段 `hintSymbolsGridStyle`（官方文档只提到这个字段名，没给出完整写法，这次是对照一份官方皮肤源码里 `t9OneButton`–`t9NineButton` 的真实编译结果才确认的结构）。`Constants/Keyboard.libsonnet` 的 `t9OneButton` 挂 `hintSymbolsGridStyle: 't9OneButtonGridStyle'`，网格本体和 4 个格子样式在 `PinyinPortrait.libsonnet / PinyinLandscape.libsonnet` 的 `newT9OneButtonSymbolsGrid`。
  - 格子背景复用 `alphabeticHintBackgroundStyle`（气泡同款），选中格背景用 `blueButtonBackgroundColor`（浅色 `#007AFF`、深色 `#0A84FF`）；不移动松手执行按钮自身的点击动作（逗号），所以预选中第 0 格对齐逗号。
  - 打字中（`preediting`，键面变「分隔」）用 `hintSymbolsGridStyle: ~` 去掉网格，和去掉上下滑一致。
- **`1` 键键面文字位置**：`Keyboard.libsonnet` 中 `t9OneButton` 现在不写 `center`，用默认居中（`x: 0.5, y: 0.5`），和 2–9 键的字母组一致。曾经单独显示逗号时写过 `{ x: 0.5, y: 0.4 }` 把偏低的逗号字形上移，现在键面是整组「，。？#」文字，继续上移会和正上方的数字角标「1」重叠，所以改回默认值。
- **26 键角标**：`AlphabeticKeyboard.libsonnet` 的 `newSwipeLetterButton` 统一生成字母键的上下角标和滑动气泡，上方位置在 `topBadgeLabelUpParams`（`y: 0.2`），下方位置在 `bottomBadgeLabelDownParams`（`y: 0.8`）。能输入字符的滑动会弹出气泡，快捷指令不弹。
- **纵向候选行高与收回键**：`Toolbar.libsonnet` 的 `newT9VerticalCandidatesOverrides`。行高取 `t9PinyinBarMetrics.candidatesRowHeight`，行数 = （候选词行 + 按键区高度）÷ 行高取整，余数放在底部留白；收回键列宽 44（与展开键相同）。`maxColumns`（当前 6）在 `Constants/Keyboard.libsonnet` 的 `verticalCandidateStyle`。
- **分隔线颜色**：`Constants/Colors.libsonnet` 的 `t9PinyinDividerColor`；粗细为顶部行高里的 `dividerHeight`（0.5pt，2 倍屏上正好 1 像素）。
- **常态工具栏**：`Toolbar.libsonnet` 的 `newToolbarLayout(showDivider)`（九键 `true` 显示分隔线，数字键盘、26 键 `false`）。未打字时元书显示的是 `toolbarLayout`，这里用与横向候选相同的行结构，最后一行放 8 个图标；改顶部行高时它会自动跟着变。打字出现候选和展开候选时工具栏会被候选盖住。

## 发布

仓库内置 `.github/workflows/release.yml`：

- 推送到 `main` 分支且改动了 `jsonnet/**`、`README.md`、`demo.png` 或工作流文件时，自动编译 jsonnet、打包 `.cskin` 并创建 GitHub Release；也可以在 Actions 页面手动运行 `Build T9_skin_Short_press_ios skin`。
- 版本号自动递增（`v1.0`、`v1.1`…）。
- 发布包包含 `config.yaml`、`demo.png`、`README.md`、`light/`、`dark/`、`jsonnet/`，其中 yaml 由工作流从源码重新生成。

## 版本更新

> 说明：v1.30「迁移到 Schema v2」这条记录之后的旧记录（v1.35 及以下）沿用上游仓库的编号，与本仓库的 Release 版本号不是同一次发布；本仓库 GitHub Release 的版本号由发布流程按 tag 自动递增（v1.26–v1.29 对应这些改动），从 v1.30 起两者一致。

- **v1.43**：`1` 键键面文字改回全角 `，。？#`（不用半角写法），同时把这个键的字号单独缩小为 13（其它键仍是 17），让 4 个字符看起来紧凑一些。
  - 说明：元书的文字样式没有字距 / 字间距参数，全角标点字形自带的留白没法直接收紧，缩小字号是唯一能让绝对间距变小的办法；相对的留白比例不会变，所以不会和原生做到完全一样紧凑。
  - 苹果版在 `T9Keyboard.libsonnet` 里对 `t9OneButtonForegroundStyle` 单独覆盖字号（不影响 2–9 键共用的 `t9ButtonTextFontSize`）；另一工程直接在 `Constants/Keyboard.libsonnet` 的 `t9OneButton.params.fontSize` 改成 `13`。

- **v1.42**：`1` 键键面中间的整组符号文字由全角 `，。？#` 改为半角写法 `,.?#`，字距收紧，不再显得松散。
  - 原因：全角中文标点（，。？）每个字形自带较宽的留白，4 个全角字符连在一起占位很宽，看起来很松散；改用半角写法后每个字符本身更窄，整体更紧凑。
  - 只影响键面显示的这一行文字；点击、上滑 `1`、下滑 `。`、长按网格里的符号，实际输入的仍然是原来的全角符号，没有变化。

- **v1.41**：修正 `1` 键键面文字「，。？#」和正上方数字角标「1」重叠的问题。
  - 原因：`center: { x: 0.5, y: 0.4 }` 是以前只显示单个逗号时，为了把贴在字框左下角的逗号字形上移而加的；现在键面是整组 4 个字符，继续上移会顶到上方的「1」角标。
  - `Constants/Keyboard.libsonnet` 的 `t9OneButton` 去掉这个 `center` 覆盖，改回默认居中（与 2–9 键字母组一致，它们都没有单独设置 `center`）。

- **v1.40**：`1` 键键面中间的文字由单个 `，` 改为整组 `，。？#`，与原生九键「，。？！」键帽的视觉一致；点击仍只输入逗号，不影响任何动作。
  - `Constants/Keyboard.libsonnet` 的 `t9OneButton`：`text` 由 `'，'` 改为 `'，。？#'`，字号、位置不变。

- **v1.39**：`1` 键下滑由 `？` 改为 `。`；长按符号网格最后一格由 `！` 改为 `#`，网格四格变为 `，` `。` `？` `#`；上滑 `1` 不变。
  - `Constants/Keyboard.libsonnet` 的 `t9OneButton`：`swipeDownAction` / `swipeDownText` 改为 `。`。
  - 网格第 4 格（`t9OneButtonGridCell3`）的 `action` / 文字改为 `#`。

- **v1.38**：`1` 键新增长按符号网格，长按可从 `，` `。` `？` `！` 里选一个，替换掉默认输入的逗号（苹果原生九键「，。？！」键的效果）。
  - 不移动松手＝按钮自身的点击动作（输入逗号，不变）；拖到网格里其他格子再松手＝输入那个符号。点击、上滑 `1`、下滑 `？` 都不受影响。
  - 用的是元书官方字段 `hintSymbolsGridStyle`；官方文档只提到这个字段名，没给出完整写法，这次是对照一份官方皮肤源码（`t9OneButton`–`t9NineButton` 的真实编译结果）里的用法才确认的结构（`symbolRows`、每格的 `action`/`foregroundStyle`、`selected`、`selectedBackgroundStyle` 等）。
  - 打字中（预编辑态，键面变「分隔」）不显示网格，和去掉上下滑的写法一致（`hintSymbolsGridStyle: ~`）。
  - 网格背景复用气泡同款的 `alphabeticHintBackgroundStyle`；选中格背景用 `blueButtonBackgroundColor`（浅色 `#007AFF`、深色 `#0A84FF`）。

- **v1.37**：工具栏「剪贴板」按钮改为「粘贴」，其余 7 个图标不变。
  - 原按钮打开剪贴板面板（`#showPasteboardView`，图标 `arrow.down.doc`），现改为标准快捷指令 `#paste`（图标 `arrow.down.doc.fill`，与粘贴相关但和剪贴板图标区分开）；按钮位置、宽度、按下气泡（气泡文字改为「粘贴」）都不变。

- **v1.36**：九键、数字键盘、26 键常态工具栏改为同一套 8 个图标，九键 `2`–`9` 键去掉下滑功能（移植自 hamster3_T9_skin_copy_ios v2.30）。
  - 工具栏从左到右：键盘菜单、行首、Tab、常用语、粘贴、换行、行尾、收起键盘，等宽排列（每个占 1/8），位于分隔线下方、紧贴按键区的一行；背景用工具栏底色（几乎透明），图标字号由 20 调小为 17；键盘菜单、收起键盘图标距键盘边缘的位置与之前相同。
  - 常用语与键盘菜单里的同名子菜单一致（`#showPhraseView`，需要开启「完全访问」）；常用语图标 `doc.plaintext`；粘贴用标准快捷指令 `#paste`，图标 `arrow.down.doc.fill`；行首 / Tab / 换行 / 行尾沿用 26 键原来的图标。中间 6 个图标按下弹文字气泡，键盘菜单、收起键盘不弹。
  - 数字键盘原来常态顶部是空白，现在也显示这 8 个图标（不显示分隔线），三种键盘切换时顶部一致；数字键盘工具栏不弹按下气泡（实测元书在数字键盘上显示工具栏气泡时整块键盘区会变空白，松手才恢复）。
  - 九键 `2`–`9` 键原来下滑的 Tab / 粘贴 / 换行 / 行首 / 行尾 / 全选 / 剪切 / 复制全部去掉，键面正下方不再显示提示；`1` 键下滑 `？` 保留。
  - 26 键工具栏与九键相同（不显示分隔线），原来的全选 / 剪切 / 复制 / 粘贴 / 清空 / 撤销图标去掉，图标背景由键帽色块改为工具栏底色；键盘菜单、收起键盘从最上面一行移到图标这一行；清空 / 撤销仍可用删除键上滑 / 下滑。
  - 更新预览图 `demo.png`（深色，常态九键 + 新工具栏）。
  - 实现方式：`Toolbar.libsonnet` 新增 `toolbarFunctionIcons`、`newToolbarButtons(isDark, withHint)`、`newToolbarLayout(showDivider)` 并导出为 `toolbarButtons` / `toolbarLayout`，九键、数字键盘、26 键的 `new()` 里叠加使用；`newToolbar` 去掉 `useFunctionIconBar` / `showSettingsButton` 参数；`Constants/Keyboard.libsonnet` 删除 `t9TwoButton`–`t9NineButton` 的 `swipeDownAction` / `swipeDownText`。

- **v1.35**：键盘菜单（元书设置）按钮图标由 `slider.horizontal.3`（滑杆）改为 `circle.grid.3x3`（3×3 圆点网格），九键与 26 键顶部工具栏都已更换，点击动作仍为 `#keyboardMenu`，字号 20 不变。
  - 实现方式：`jsonnet/Components/Toolbar.libsonnet` 的 `t9SettingsButtonForegroundStyle` 中 `systemImageName` 改为 `circle.grid.3x3`。
  - 涉及八份生成文件（`light/` 与 `dark/` 的 `portraitPinyin.yaml`、`landscapePinyin.yaml`、`alphabeticPortrait.yaml`、`alphabeticLandscape.yaml`）。
  - 键盘菜单图标和收起键盘图标分别往两侧边缘靠近：图标在按钮格内不再居中，左边图标 `center.x` 0.35、右边图标 0.65（按钮宽度与可点范围不变）。

- **v1.33**：按键加上与 iOS 原生键盘一致的底部阴影，由扁平改为略带立体感。
  - 字母键、功能键、蓝色回车键底部加 1pt 阴影边：浅色 `#898A8D`、深色黑色，按下时保持。
  - 实现方式：`jsonnet/Components/BasicStyle.libsonnet` 的三种按键背景改用 `Colors.libsonnet` 的 `lowerEdgeOfButtonNormalColor` / `lowerEdgeOfButtonHighlightColor`，并新增 `keyLowerEdgeHeight`（默认 1，改成 0 即恢复扁平）；`Utils.libsonnet` 的 `newGeometryStyle` 支持 `lowerEdgeHeight`。
  - 涉及全部 12 份生成文件。

- **v1.32**：纵向候选展开态改为与原生九键一致。
  - 候选词每一行与横向候选词行等高（40pt）：竖屏 6 行、横屏 5 行，第一行正好落在横向候选词行的位置，展开 / 收起时第一行候选不再变高。此前固定 5 行把可用高度平分，每行约 48pt。
  - 右侧按钮列只保留「收回」键：去掉退格、下一页、上一页三个键；收回键位置、宽度（44）与横向候选栏的展开键相同，无底色，图标改为向上箭头 `chevron.up`（字号 17）。
  - 横向候选栏展开键左侧加一条与拼音栏分隔线同色的竖向细分隔线（宽 0.5，上下各留 10）；纵向候选的收回键左侧不加，与原生一致。
  - 横向候选栏展开键图标由向右箭头改为与原生一致的向下箭头 `chevron.down`，字号由 20 改为 17，与收回键一样大。
  - 纵向候选每个单元格上下留白改为（行高 40 − 文字行高约 19）÷ 2 = 10.5，单元格自然高度正好等于行高，每一行都和第一行一样高。
  - 纵向候选行间的横向分隔线改为与拼音栏下方分隔线同色（浅色 `#8C8C8C`、深色 70% 黑）。
  - 实现方式：`jsonnet/Components/Toolbar.libsonnet` 新增 `newT9VerticalCandidatesOverrides`，按横竖屏计算 `maxRows` 和底部留白，并生成 `t9VerticalReturnButton` / `t9VerticalReturnColumnStyle`；`t9PinyinBarVerticalCandidatesRows` 右侧列改用这两个节点。
  - 涉及全部 12 份生成文件（三种键盘共用这套顶部区域）。

- **v1.31**：九键字母键 / `1` 键 / 「分隔」字号调为 17、字母组用窄空格拉开字距；九键 Emoji 键改为颜文字 `^_^`；数字键盘删除键（⌫）新增上滑「清空」、下滑「撤销」，与九键、26 键删除键的操作一致；键面只保留删除图标，滑动时弹气泡（上滑「清空」、下滑「撤销」），点按不弹气泡。
  - 实现方式：`NumericPortrait.libsonnet` / `NumericLandscape.libsonnet` 改用 `t9BackspaceButton` 的参数生成删除键，并追加与九键相同的 `backspaceButtonHintStyle` 及两个气泡文字样式。
  - 涉及四份生成文件（`light/` 与 `dark/` 的 `portraitNumeric.yaml`、`landscapeNumeric.yaml`）。
  - 九键 Emoji 键常态键面由 SF Symbol 笑脸图标 `face.smiling` 改为与苹果原生九键一致的颜文字 `^_^`（由两个 `^` 和一个 `_` 三层文字拼成，两个 `^` 紧贴嘴巴，比单个字符串更紧凑；间距、字号、上下位置可在 `Keyboard.libsonnet` 的 `t9RestInputButton.kaomoji` 调整）；点击仍打开表情键盘，打字中仍切换为「重输」。涉及 `Keyboard.libsonnet` 的 `t9RestInputButton`，以及 `light/` 与 `dark/` 的 `portraitPinyin.yaml`、`landscapePinyin.yaml`。
  - 九键键面字体统一：中间字母键（竖屏原 18、横屏原 14）、`1` 键「，」和打字中的「分隔」统一为 17，横竖屏相同；两侧 `123` / `#@¥` / `ABC` / 回车 / 「重输」保持 16。字母之间用窄空格（U+2009）隔开，如 `A B C`、`W X Y Z`，字距比普通空格小，更接近原生。涉及 `Fonts.libsonnet` 的 `t9ButtonTextFontSize` / `t9ButtonLandscapeTextFontSize`、`Keyboard.libsonnet` 的 `t9TwoButton`–`t9NineButton`，以及 `light/` 与 `dark/` 的 `portraitPinyin.yaml`、`landscapePinyin.yaml`。

- **v1.30**：皮肤规范从 Schema v1 迁移到 **Schema v2**，并按「输入框是否有内容」重做回车变蓝。
  - `config.yaml` 声明 `schemaVersion: 2`，元书导入时不再触发 v1 → v2 自动升级，也不会生成 `.old` 备份。
  - 回车：浅色模式下输入框有内容（含未上屏拼音）且非换行类型时变蓝，删空立即变灰，收起再呼出键盘也能正确显示；深色模式始终灰色；空框禁用回车的输入框为空时回车不可点击。三种键盘共用同一规则，原来 `[1,4,7]` 与 `[1,4,7,9,10]` 两处蓝色范围不一致的问题一并消除。
  - 大小写、打字中的按键变化改为 v2 改写块：字母键 / Shift 用 `uppercased` / `capsLocked`；空格「选定」、`1` 键「分隔」（打字中不响应上下滑）、`^_^`/「重输」、数字键盘 `.` 用 `preediting`。
  - 删除全部 v1 通知：26 键的 52 条字母监听、九键回车蓝色锁定及 12 个文字样式、未被引用的回车通知；同时移除 `enterBlueOnLetter`、`enterBlueForegroundMode`、`manifestWithAnchor`。浅色 26 键文件从约 72KB 降到约 55KB。
  - 涉及源码：`main.jsonnet`、`BasicStyle.libsonnet`、`Keyboard.libsonnet`、`PinyinPortrait/Landscape.libsonnet`、`NumericPortrait/Landscape.libsonnet`、`AlphabeticKeyboard.libsonnet`；以及全部 12 份生成文件和 `config.yaml`。

- **v1.35**：取消工具栏「元书设置」「收起键盘」两个按钮的点按气泡，T9 拼音键盘和 26 键都取消，点按后直接执行动作，不再弹出文字提示。
  - 实现方式：按钮定义去掉 `hintStyle`，并删除对应的 `…HintStyle` / `…HintForegroundStyle` 样式；按钮的位置、图标、动作不变。v1.34 里为气泡做的加宽和文字偏移一并撤掉。
  - 涉及八份生成文件（`light/` 与 `dark/` 的 `portraitPinyin.yaml`、`landscapePinyin.yaml`、`alphabeticPortrait.yaml`、`alphabeticLandscape.yaml`）。

- **v1.34**：修正工具栏「元书设置」「收起键盘」两个按钮的点按气泡。
  - T9 拼音键盘：气泡宽度由 56 加到 84，「元书设置」「收起键盘」四个字能完整显示。
  - 26 键：这两个按钮在工具栏最上面一行，上方只有预编辑区，气泡弹不到按钮上方，会被压回按钮原位、被手指挡住。现在把气泡加宽到 150，并把文字推到远离手指的一侧：左边「元书设置」的文字靠右（`center.x` 0.72），右边「收起键盘」的文字靠左（`center.x` 0.28），手指按住时也能看到文字。
  - 实现方式：`jsonnet/Components/Toolbar.libsonnet` 的 `newT9SettingsButton` / `newT9DismissButton` 新增 `onTopRow` 参数（`newToolbar` 按 `useFunctionIconBar` 传入），T9 用 84 宽气泡，26 键用 150 宽气泡并给气泡文字加 `center` 偏移。顺带把 26 键生成文件里这两个按钮的名字统一成源码实际生成的 `t9SettingsButton` / `t9DismissButton`（之前生成文件里写成了 `funcSettingsButton` / `funcDismissButton`，功能相同，但和源码编译结果不一致）。
  - 涉及八份生成文件（`light/` 与 `dark/` 的 `portraitPinyin.yaml`、`landscapePinyin.yaml`、`alphabeticPortrait.yaml`、`alphabeticLandscape.yaml`）。

- **v1.33**：九键拼音键盘删除键（⌫）去掉键面正上方 / 正下方的「清空」「撤销」角标，键面只保留删除图标，与 26 键删除键一致；上滑清空、下滑撤销的功能和滑动气泡不变。
  - 实现方式：`jsonnet/Components/PinyinPortrait.libsonnet` / `PinyinLandscape.libsonnet` 生成九键删除键时不再覆盖 `foregroundStyle` 为三层数组，也不再生成 `backspaceButtonSwipeUpForegroundStyle` / `backspaceButtonSwipeDownForegroundStyle` 两个角标样式。
  - 涉及四份生成文件（`light/` 与 `dark/` 的 `portraitPinyin.yaml`、`landscapePinyin.yaml`）。

- **v1.32**：九键拼音键盘删除键（⌫）滑动时新增气泡提示：上滑弹「清空」、下滑弹「撤销」，点按删除不弹气泡，写法与 26 键删除键（v1.31）一致。
  - 键面原有的「清空」「撤销」角标保留不变，上下滑动作不变。
  - 实现方式：`jsonnet/Components/PinyinPortrait.libsonnet` / `PinyinLandscape.libsonnet` 在生成九键删除键后追加 `backspaceButtonHintStyle`，只配 `swipeUpForegroundStyle` / `swipeDownForegroundStyle`，气泡底色 `alphabeticHintBackgroundStyle` 作为滑动前景数组的第一层，hintStyle 本身不设 `backgroundStyle` / `foregroundStyle`，所以点按时不会出现空白气泡。
  - 涉及四份生成文件（`light/` 与 `dark/` 的 `portraitPinyin.yaml`、`landscapePinyin.yaml`）。

- **v1.31**：26 键英文键盘删除键（⌫）新增上滑「清空」（`#deleteText`）、下滑「撤销」（`#undo`），与九键删除键功能一致。
  - 键面保持原样，只显示删除图标，不加「清空」「撤销」角标；滑动时弹气泡提示，上滑显示「清空」、下滑显示「撤销」（点按不弹气泡）。
  - 实现方式：`jsonnet/Components/AlphabeticKeyboard.libsonnet` 生成删除键时在 `params.keyboard.backspaceButton.params` 之后合并 `swipeUpAction` / `swipeDownAction`（不加 `swipeUpText` / `swipeDownText`），再追加 `backspaceButtonHintStyle`（上滑「清空」/ 下滑「撤销」文字气泡，字号 20、宽 60；气泡底色 `alphabeticHintBackgroundStyle` 作为滑动前景数组的第一层，hintStyle 本身不设 backgroundStyle / foregroundStyle，所以点按不弹空白气泡）；共享的 `backspaceButton` 定义本身未改，数字键盘删除键不受影响。
  - 涉及四份生成文件（`light/` 与 `dark/` 的 `alphabeticPortrait.yaml`、`alphabeticLandscape.yaml`）。

- **v1.30**：26 键顶部新增「元书设置」（SF Symbol `slider.horizontal.3`，动作 `#keyboardMenu`）和「收起键盘」（SF Symbol `keyboard.chevron.compact.down`，动作 `dismissKeyboard`）图标按钮，与 T9 拼音键盘工具栏的同名按钮对称、功能一致。
  - 位置：放在音节占位行（原本完全空白的那一行，候选词行上方）左右两端，宽度比例 0.17（与 123/#@¥/ABC 对齐宽度一致），中间透明占位格自动填满剩余空间；**不占用**原有候选词行的 10 个编辑功能图标（行首…行尾），那一行维持原样不变，避免这一行过于拥挤。
  - 样式：背景用工具栏底色（近乎透明的 `keyboardBackgroundStyleName`），与 T9 拼音键盘工具栏左右按钮的「融入背景」处理完全一致。
  - 实现方式：`jsonnet/Components/Toolbar.libsonnet` 的 `functionToolbarLayout` 把原本留空的音节占位行（`t9PinyinRowStyleName`）改为「左按钮 + 占位 + 右按钮」三个 Cell；按钮定义直接复用 T9 工具栏已有的 `t9SettingsButtonName` / `t9DismissButtonName`（同一套样式/action），26 键调用 `toolbar.new(...)` 时新增 `showSettingsButton=true` 让这两个按钮的样式随 T9 一起生成。`functionToolbarIcons` 数组本身未改动，仍是原来的 10 项。
  - 涉及四份生成文件（`light/` 与 `dark/` 的 `alphabeticPortrait.yaml`、`alphabeticLandscape.yaml`）。

- **v1.29**：T9 拼音键盘工具栏右侧新增「收起键盘」图标按钮（SF Symbol `keyboard.chevron.compact.down`，标准动作 `dismissKeyboard`），与左侧「元书设置」按钮对称。
  - 同样只在常态（未打字、还没有候选）显示；打字出现候选和展开候选时不出现。
  - 位于候选词占位行（分隔线下方）最右侧，水平对齐下方九键右列（退格/^_^/换行，宽度比例 0.17）；中间透明占位格自动填满两个按钮之间的剩余空间。背景同样用工具栏底色，风格与左侧按钮一致。
  - 实现方式：`jsonnet/Components/Toolbar.libsonnet` 新增 `newT9DismissButton`，常态工具栏最后一行（`t9IdleToolbarLastRowWithSettings`）由「左按钮 + 占位 + 右按钮」三个 Cell 组成；`newToolbar` 的 `showSettingsButton` 开关现在同时挂载设置按钮和收起键盘按钮。
  - 涉及四份生成文件（`light/` 与 `dark/` 的 `portraitPinyin.yaml`、`landscapePinyin.yaml`）。

- **v1.28**：T9 拼音键盘工具栏左侧新增「元书设置」图标按钮（SF Symbol `slider.horizontal.3`），点击打开元书输入法内置的「键盘菜单」页面（符号栏/切换输入法/Emoji/方案切换/常用语/剪贴板/脚本/设置…的图标网格），对应官方 shortcut `#keyboardMenu`。
  - **只在常态（未打字、还没有候选）显示**；一旦打字出现拼音音节栏和候选词，或展开成纵向候选列表，按钮会消失，不遮挡拼音音节栏和候选词栏的显示。
  - 按钮位于「123」键正上方（九键左列宽度占比 0.17，与 123/#@¥/ABC 对齐），在分隔线**下方**的候选词占位行（40pt，紧贴按键区上方），与横向候选展开按钮同高，图标用标准工具栏图标字号 20pt。
  - 背景不用字母键那种白色（浅色模式）/灰色（深色模式）按键色块，改用工具栏底色本身（几乎透明的 `keyboardBackgroundStyle`，浅色 `#ffffff03`、深色 `#00000003`），让图标直接融入工具栏背景，不会像九键字母键那样突出一块按钮色块。
  - 分隔线保持单一整行 Cell，横向贯穿整个键盘宽度，不会因为左侧按钮而被从中间断开或分成两段。
  - 实现方式：`jsonnet/Components/Toolbar.libsonnet` 只替换常态工具栏（`t9IdleToolbarLayout`）的第 4 行（候选词占位行）为「按钮 + 透明占位」两个 Cell（按钮自身带固定宽度 `size: {width: {percentage: 0.17}}`），第 1~3 行（拼音音节占位、分隔线、间隔）保持原样不变；打字出现候选（`horizontalCandidatesLayout`）和展开候选（`verticalCandidatesLayout`）两种状态始终使用未修改的原始布局；`newToolbar` 新增 `showSettingsButton` 开关，只有 T9 拼音键盘（`PinyinPortrait.libsonnet` / `PinyinLandscape.libsonnet`）传 `true`。
  - 数字键盘复用同一套工具栏高度但不传这个开关，所以不受影响，仍保持原样。
  - 涉及四份生成文件（`light/` 与 `dark/` 的 `portraitPinyin.yaml`、`landscapePinyin.yaml`）。

- **v1.27**：
  - T9 拼音键盘 `2`–`9` 键下滑功能重新编排：`2` Tab、`3` 粘贴、`4` 换行、`5` 行首、`6` 行尾、`7` 全选、`8` 剪切（不变）、`9` 复制。涉及 `jsonnet/Constants/Keyboard.libsonnet` 中 `t9TwoButton`–`t9NineButton` 的 `swipeDownAction` / `swipeDownText`，以及四份生成文件（`light/` 与 `dark/` 的 `portraitPinyin.yaml`、`landscapePinyin.yaml`）。
  - 26 键英文键盘 `l` 键上滑符号由 `"` 改为 `\`。涉及 `jsonnet/Constants/Keyboard.libsonnet` 中 `lButton.swipeUpAction`，以及四份生成文件（`light/` 与 `dark/` 的 `alphabeticPortrait.yaml`、`alphabeticLandscape.yaml`）。
  - 数字键盘、九键其他按键不受影响。

- **v1.26**：修复「Emoji/重输」状态联动键的两个问题：1）常态点击无反应——改用正确的 `keyboardType: 'emojis'` 动作切换到系统内置 Emoji 键盘（元书 V1 皮肤里并无 `#emojiKeyboard` 这个快捷指令，之前用错了）；2）预编辑态键面文字不变——改用元书皮肤的 `notification`（`notificationType: preeditChanged`）机制覆盖前景样式，而不是并不存在的 `preeditStateForegroundStyle` 字段。

- **v1.25**：T9 拼音键盘右侧「重输」键改为状态联动按键：常态下是 Emoji 功能键（苹果原生「笑脸」符号 `face.smiling`），点击打开表情键盘；拼音预编辑状态下自动切换回原「重输」功能（清空预编辑拼音）。26 键、数字键盘不受影响。

- **v1.24**：「撤销」图标改为 `arrow.uturn.left.square.fill`（原为 `arrow.uturn.right.square.fill`），语义上更贴近"撤回上一步"的左转箭头。

- **v1.23**：26 键顶部功能图标工具栏改为每个图标带独立键帽色块（复用字母键的背景样式），不再是默认透明底，视觉上和字母键更统一协调。

- **v1.22**：
  - 26 键新增顶部**功能图标工具栏**：行首 / Tab / 全选 / 剪切 / 复制 / 粘贴 / 清空 / 撤销 / 换行 / 行尾十个 SF Symbols 图标按钮，复用原本空白的候选词栏区域，不占用额外高度。
  - 原来挂在 `q`（行首）/ `o`（Tab）/ `p`（行尾）下滑和 `z`/`x`/`c`/`v`/`b`/`n`/`m` 下滑上的这 10 个编辑快捷操作，已全部移除下滑绑定，改由顶部工具栏触发。
  - `z`/`x`/`c`/`v`/`b`/`n`/`m` 新增上滑符号：`*` `&` `(` `)` `[` `]` `;`。
  - 功能图标按钮按下时弹出气泡显示对应文字说明（如「行首」「撤销」），方便新手记住图标含义。
- **v1.21**：
  - 纵向候选底部的上一页 / 下一页 / 返回 / 退格 4 个按钮，改为圆润胶囊形，贴近顶部分隔线；「返回」图标改为倒退箭头。
  - 又改为：这 4 个按钮从候选词下方移到候选词右侧，纵向排成一列，从上到下为返回 / 退格 / 下一页 / 上一页；按整体比例缩小（列宽、留白、圆角、图标字号一起调小），不单独放大某一项。
- **v1.20**：
  - 九键：刚打开键盘（未打字）时拼音栏与候选词栏之间的分隔线也常态显示，开始打字后位置不变。
  - 九键顶部分隔线颜色改为与 iOS 17.6 原生一致（浅色 `#8C8C8C`、深色黑色 70%），比之前更清晰。
- **v1.19**：
  - 九键：删除键上滑「清空」、下滑「撤销」，键面正上方 / 正下方显示提示；`7` 键下滑改为「换行」；`8` 键下滑改为「剪切」，`9` 键下滑改为 Tab（撤销、换行分别移到删除键和 `7` 键）；九键 `9` 与 26 键 `o` 的 Tab 提示统一显示为文字 `Tab`。26 键、数字键盘不变。
- **v1.18**：
  - T9 拼音键盘：`2`–`9` 下滑编辑操作（行首 / 行尾 / 全选 / 复制 / 粘贴 / 清空 / 撤销 / 换行）；数字角标从右上角移到正上方，下滑提示显示在正下方，上下对称；`1` 键改为中间 `，`、上方 `1`、下方 `？`，逗号略微上移居中。
  - 26 键英文键盘：增加上下滑符号与编辑操作（`q` 行首、`p` 行尾、`z` 撤销、`x` 剪切、`c` 复制、`v` 粘贴、`b` 全选、`n` 清空、`m` 换行、`o` Tab）；`.` 键不设上下滑；第二行 `a`–`l` 只保留上滑，依次为 `#` `@` `:` `-` `_` `'` `,` `/` `"`（下滑清空）；滑动气泡与实际输入一致。
  - 源码：26 键字母键改用统一的 `newSwipeLetterButton` 生成，`AlphabeticKeyboard.libsonnet` 精简约 280 行。

## License

仅供个人学习与使用；基于元书输入法皮肤格式制作。

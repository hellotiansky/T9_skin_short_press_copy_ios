local colors = import '../Constants/Colors.libsonnet';
local fonts = import '../Constants/Fonts.libsonnet';
local keyboardParams = import '../Constants/Keyboard.libsonnet';
local basicStyle = import 'BasicStyle.libsonnet';
local utils = import 'Utils.libsonnet';


local newCandidateStyle(param={}, isDark=false) =
  utils.extractProperties(
    param,
    [
      'insets',
      'indexFontSize',
      'indexFontWeight',
      'textFontSize',
      'textFontWeight',
      'commentFontSize',
      'commentFontWeight',
    ]
  )
  + utils.extractColors(
    param,
    [
      'backgroundColor',
      'separatorColor',
      'highlightBackgroundColor',
      'preferredBackgroundColor',
      'preferredIndexColor',
      'preferredTextColor',
      'preferredCommentColor',
      'indexColor',
      'textColor',
      'commentColor',
    ],
    isDark
  );

local toolbarBackgroundStyleName = basicStyle.keyboardBackgroundStyleName;
local horizontalCandidateBackgroundStyleName = basicStyle.keyboardBackgroundStyleName;
local verticalCandidateBackgroundStyleName = basicStyle.keyboardBackgroundStyleName;

// MARK: - 横排候选字

local horizontalCandidatesCollectionViewName = 'horizontalCandidates';
local expandButtonName = 'expandButton';
local horizontalCandidatesLayout = [
  {
    HStack: {
      subviews: [
        {
          Cell: horizontalCandidatesCollectionViewName,
        },
        {
          Cell: expandButtonName,
        },
      ],
    },
  },
];

// MARK: - T9 拼音音节候选栏（横向）
// 借鉴参考皮肤的做法：在 horizontalCandidatesLayout 里用 VStack 把
// 「音节栏 + 分隔线 + 间隔 + 候选词栏」叠起来，点击音节可筛选候选词。
local t9HorizontalSymbolsName = 't9HorizontalSymbolsCollection';
local t9PinyinDividerName = 't9PinyinDivider';
local t9PinyinDividerSpacerName = 't9PinyinDividerSpacer';
local t9PinyinRowStyleName = 't9PinyinRowStyle';
local t9HorizontalCandidatesRowStyleName = 't9HorizontalCandidatesRowStyle';
local t9PinyinDividerRowStyleName = 't9PinyinDividerRowStyle';
local t9PinyinDividerSpacerRowStyleName = 't9PinyinDividerSpacerRowStyle';
// 横向候选栏展开键左侧的竖向分隔线（收回键左侧不加，与原生一致）
local t9ExpandButtonDividerName = 't9ExpandButtonDivider';
// 纵向候选展开态继续复用横向 T9 音节集合，保持展开前后的筛选栏一致。

// 防跳动：常态（横向候选）与展开态（纵向候选）的顶部「音节栏 + 分隔线 + 间隔」
// 必须使用完全相同的容器内边距和行高，切换时音节栏才不会被压缩或上下错位。
//  - 两种状态的容器 insets 统一为 0（原先常态有 top 8 / bottom 1 / left 3，展开态没有，
//    导致常态 74pt 的行高总和被塞进 65pt 的可用高度里而被等比压缩）。
//  - 两种状态共用同一组行样式，不再区分 Expanded 版本。
//  - 常态各行高度之和恰好等于 toolbarHeight，不再发生压缩。
local t9PinyinBarMetrics = {
  // 实机对比 34/36/38/40/42 后选定 36 pt
  pinyinRowHeight: 36,
  dividerHeight: 0.5,
  dividerSpacerHeight: 1.5,
  candidatesRowHeight: 40,
};
local t9PinyinBarTotalHeight =
  t9PinyinBarMetrics.pinyinRowHeight + t9PinyinBarMetrics.dividerHeight
  + t9PinyinBarMetrics.dividerSpacerHeight + t9PinyinBarMetrics.candidatesRowHeight;
local t9PinyinBarContainerInsets = { top: 0, left: 0, bottom: 0, right: 0 };

// 音节栏（mi ni m n o …）的间距参数。
// 注意：实测（2026-11）元书的 t9HorizontalSymbols 音节栏不读取皮肤里的间距、宽度、
// 字号等设置，以下参数及 t9PinyinCellStyle / t9PinyinCellForegroundStyle 修改后均无效果，
// 音节间距由元书内部决定。保留这些值以便元书日后开放配置时直接调整。
//  interCellSpacing：相邻两个音节之间的空隙
//  cellPaddingX    ：每个音节文字左右的留白
//  maxColumns      ：一屏最多显示的音节个数
local t9PinyinSymbolSpacing = {
  interCellSpacing: 36,
  cellPaddingX: 24,
  maxColumns: 7,
};

local t9PinyinBarRows = [
  {
    HStack: {
      style: t9PinyinRowStyleName,
      subviews: [{ Cell: t9HorizontalSymbolsName }],
    },
  },
  {
    HStack: {
      style: t9PinyinDividerRowStyleName,
      subviews: [{ Cell: t9PinyinDividerName }],
    },
  },
  {
    HStack: {
      style: t9PinyinDividerSpacerRowStyleName,
      subviews: [{ Cell: t9PinyinDividerSpacerName }],
    },
  },
  {
    HStack: {
      style: t9HorizontalCandidatesRowStyleName,
      subviews: [
        { Cell: horizontalCandidatesCollectionViewName },
        { Cell: t9ExpandButtonDividerName },
        { Cell: expandButtonName },
      ],
    },
  },
];
local t9PinyinBarLayout = [{ VStack: { subviews: t9PinyinBarRows } }];

// 九键常态（没有输入拼音、还没有候选）时显示的工具栏：
// 行结构、行高与打字时的横向候选完全相同，只是音节栏和候选词栏留空，
// 这样分隔线在刚打开键盘时就常态显示（与 iOS 原生九键一致），开始打字后位置也不会跳动。
local t9IdleToolbarRows = [
  {
    HStack: {
      style: t9PinyinRowStyleName,
      subviews: [{ Cell: t9PinyinDividerSpacerName }],
    },
  },
  {
    HStack: {
      style: t9PinyinDividerRowStyleName,
      subviews: [{ Cell: t9PinyinDividerName }],
    },
  },
  {
    HStack: {
      style: t9PinyinDividerSpacerRowStyleName,
      subviews: [{ Cell: t9PinyinDividerSpacerName }],
    },
  },
  {
    HStack: {
      style: t9HorizontalCandidatesRowStyleName,
      subviews: [{ Cell: t9PinyinDividerSpacerName }],
    },
  },
];
local t9IdleToolbarLayout = [{ VStack: { subviews: t9IdleToolbarRows } }];
// MARK: - 常态工具栏（九键、数字键盘、26 键共用）
// 只在常态（未打字、还没有候选）显示，位于分隔线下方的候选词占位行（紧贴按键区上方）；
// 打字出现候选、展开纵向候选时由候选布局盖住，不遮挡拼音栏和候选词。
// 从左到右 8 个图标等宽排列（每个占 1/8）：
//   键盘菜单、行首、Tab、常用语、剪贴板、换行、行尾、收起键盘
// 键盘菜单 `#keyboardMenu`；常用语 / 剪贴板与键盘菜单里的同名子菜单一致（`#showPhraseView` /
// `#showPasteboardView`，需要开启「完全访问」）；粘贴为标准快捷指令 `#paste`；行首 / Tab / 换行 / 行尾的图标沿用 26 键原来的图标。
// 图标项写 systemImageName；也支持写 text 显示文字（字号 toolbarTextFontSize）。
// 背景用工具栏底色（几乎透明），图标融入工具栏；中间 6 个功能图标按下时弹气泡显示文字说明，
// 键盘菜单、收起键盘不弹气泡。
// 原来九键 2–9 键下滑的 Tab / 粘贴 / 换行 / 行首 / 行尾 / 全选 / 剪切 / 复制已全部去掉，
// 全选、复制、粘贴、剪切不再保留；26 键原来的全选 / 剪切 / 复制 / 粘贴 / 清空 / 撤销图标也去掉。
local toolbarIconWidth = { percentage: 0.125 };
// 工具栏图标 / 文字字号：比按键略小，不抢按键的视觉重心（原为图标 20）
local toolbarIconFontSize = 17;
local toolbarTextFontSize = 15;
local t9SettingsButtonName = 't9SettingsButton';
local t9DismissButtonName = 't9DismissButton';
local toolbarFunctionIcons = [
  { name: 'toolbarLineStartButton', systemImageName: 'arrow.left.to.line', action: { shortcut: '#行首' }, hintText: '行首' },
  { name: 'toolbarTabButton', systemImageName: 'increase.indent', action: 'tab', hintText: 'Tab' },
  { name: 'toolbarPhraseButton', systemImageName: 'doc.plaintext', action: { shortcut: '#showPhraseView' }, hintText: '常用语' },
  { name: 'toolbarPasteboardButton', systemImageName: 'arrow.down.doc.fill', action: { shortcut: '#paste' }, hintText: '粘贴' },
  { name: 'toolbarNewlineButton', systemImageName: 'return.left', action: { shortcut: '#换行' }, hintText: '换行' },
  { name: 'toolbarLineEndButton', systemImageName: 'arrow.right.to.line', action: { shortcut: '#行尾' }, hintText: '行尾' },
];
local toolbarHintSize = { width: 56, height: 40 };

local newToolbarImageStyle(isDark, systemImageName, extra={}) =
  utils.newSystemImageStyle({
    systemImageName: systemImageName,
    normalColor: colors.toolbarButtonForegroundColor,
    highlightColor: colors.toolbarButtonHighlightedForegroundColor,
    fontSize: toolbarIconFontSize,
  } + extra, isDark);

// withHint：中间 6 个图标是否带按下气泡。数字键盘传 false：实测元书在数字键盘上显示
// 工具栏气泡时整块键盘区会变成空白（松手恢复），所以数字键盘工具栏不弹气泡。
local newToolbarButtons(isDark=false, withHint=true) =
  {
    // 键盘菜单：图标在格内略靠左（x 0.48），与改版前距键盘左边缘的位置一致
    [t9SettingsButtonName]: {
      size: { width: toolbarIconWidth },
      backgroundStyle: basicStyle.keyboardBackgroundStyleName,
      foregroundStyle: t9SettingsButtonName + 'ForegroundStyle',
      action: { shortcut: '#keyboardMenu' },
    },
    [t9SettingsButtonName + 'ForegroundStyle']:
      newToolbarImageStyle(isDark, 'circle.grid.3x3', { center: { x: 0.48, y: 0.5 } }),
    // 收起键盘：图标在格内略靠右（x 0.52），与改版前距键盘右边缘的位置一致
    [t9DismissButtonName]: {
      size: { width: toolbarIconWidth },
      backgroundStyle: basicStyle.keyboardBackgroundStyleName,
      foregroundStyle: t9DismissButtonName + 'ForegroundStyle',
      action: 'dismissKeyboard',
    },
    [t9DismissButtonName + 'ForegroundStyle']:
      newToolbarImageStyle(isDark, 'keyboard.chevron.compact.down', { center: { x: 0.52, y: 0.5 } }),
  }
  + std.foldl(
    function(acc, icon)
      acc + {
        [icon.name]: {
          size: { width: toolbarIconWidth },
          backgroundStyle: basicStyle.keyboardBackgroundStyleName,
          foregroundStyle: icon.name + 'ForegroundStyle',
          action: icon.action,
        } + (if withHint then { hintStyle: icon.name + 'HintStyle' } else {}),
        [icon.name + 'ForegroundStyle']:
          if std.objectHas(icon, 'text') then
            utils.newTextStyle({
              text: icon.text,
              fontSize: toolbarTextFontSize,
              normalColor: colors.toolbarButtonForegroundColor,
              highlightColor: colors.toolbarButtonHighlightedForegroundColor,
            }, isDark)
          else
            newToolbarImageStyle(isDark, icon.systemImageName),
      } + (if withHint then {
        [icon.name + 'HintStyle']: {
          size: toolbarHintSize,
          backgroundStyle: basicStyle.alphabeticHintBackgroundStyleName,
          foregroundStyle: icon.name + 'HintForegroundStyle',
        },
        [icon.name + 'HintForegroundStyle']: utils.newTextStyle({
          text: icon.hintText,
          fontSize: fonts.toolbarButtonTextFontSize,
          fontWeight: 'medium',
          normalColor: colors.standardCalloutForegroundColor,
        }, isDark),
      } else {}),
    toolbarFunctionIcons,
    {}
  );

// 常态工具栏布局：行结构、行高与打字时的横向候选完全相同（复用 t9IdleToolbarRows 前 3 行），
// 开始打字后位置不跳动。showDivider：九键显示拼音栏与候选词栏之间的分隔线（与 iOS 原生九键一致）；
// 数字键盘、26 键不显示。
local newToolbarLayout(showDivider=true) = [
  {
    VStack: {
      subviews: [
        t9IdleToolbarRows[0],
        {
          HStack: {
            style: t9PinyinDividerRowStyleName,
            subviews: [{ Cell: if showDivider then t9PinyinDividerName else t9PinyinDividerSpacerName }],
          },
        },
        t9IdleToolbarRows[2],
        {
          HStack: {
            style: t9HorizontalCandidatesRowStyleName,
            subviews: [{ Cell: t9SettingsButtonName }]
                      + [{ Cell: icon.name } for icon in toolbarFunctionIcons]
                      + [{ Cell: t9DismissButtonName }],
          },
        },
      ],
    },
  },
];

local newT9PinyinBar(isDark=false, isPortrait=false) = {
  // 音节栏集合
  [t9HorizontalSymbolsName]: {
    type: 't9HorizontalSymbols',
    backgroundStyle: toolbarBackgroundStyleName,
    cellStyle: 't9PinyinCellStyle',
    insets: { top: 2, left: 4, bottom: 2, right: 4 },
    interCellSpacing: t9PinyinSymbolSpacing.interCellSpacing,
    maxColumns: t9PinyinSymbolSpacing.maxColumns,
  },
  t9PinyinCellStyle: {
    backgroundStyle: 't9PinyinCellBackgroundStyle',
    foregroundStyle: 't9PinyinCellForegroundStyle',
    insets: { left: t9PinyinSymbolSpacing.cellPaddingX, right: t9PinyinSymbolSpacing.cellPaddingX },
  },
  t9PinyinCellBackgroundStyle: utils.newGeometryStyle({
    normalColor: { light: '#ffffff00', dark: '#00000000' },
    highlightColor: colors.labelColor.quaternary,
    cornerRadius: 6,
  }, isDark),
  t9PinyinCellForegroundStyle: utils.newTextStyle({
    normalColor: colors.labelColor.primary,
    highlightColor: colors.labelColor.primary,
    fontSize: 20,
  }, isDark),
  // 分隔线
  [t9PinyinDividerName]: {
    action: 'none',
    backgroundStyle: 't9PinyinDividerBackgroundStyle',
  },
  t9PinyinDividerBackgroundStyle: utils.newGeometryStyle({
    normalColor: colors.t9PinyinDividerColor,
    highlightColor: colors.t9PinyinDividerColor,
  }, isDark),
  [t9PinyinDividerSpacerName]: {
    action: 'none',
    backgroundStyle: 't9PinyinDividerSpacerBackgroundStyle',
  },
  t9PinyinDividerSpacerBackgroundStyle: utils.newGeometryStyle({
    normalColor: { light: '#ffffff00', dark: '#00000000' },
    highlightColor: { light: '#ffffff00', dark: '#00000000' },
  }, isDark),
  // 行高
  // 音节栏、分隔线、间隔在常态与展开态共用同一组样式，保证切换时位置与高度完全一致。
  // 常态四行之和 = toolbarHeight，不会被压缩。
  [t9PinyinRowStyleName]: { size: { height: t9PinyinBarMetrics.pinyinRowHeight } },
  [t9PinyinDividerRowStyleName]: { size: { height: t9PinyinBarMetrics.dividerHeight } },
  [t9PinyinDividerSpacerRowStyleName]: { size: { height: t9PinyinBarMetrics.dividerSpacerHeight } },
  [t9HorizontalCandidatesRowStyleName]: { size: { height: t9PinyinBarMetrics.candidatesRowHeight } },
};

local newHorizontalCandidatesCollectionView(isDark=false) = {
  [horizontalCandidatesCollectionViewName]: {
    type: 'horizontalCandidates',
    candidateStyle: 'horizontalCandidateStyle',
  },
  horizontalCandidateStyle: newCandidateStyle(keyboardParams.candidateStyle, isDark),
};

local newExpandButton(isDark) = {
  [expandButtonName]:
    {
      size: { width: 44 },
      action: { shortcut: '#candidatesBarStateToggle' },
    }
    + utils.newForegroundStyle(style=expandButtonName + 'ForegroundStyle'),
  [expandButtonName + 'ForegroundStyle']:
    utils.newSystemImageStyle(keyboardParams.horizontalCandidateStyle.expandButton, isDark),
};


// MARK: - 纵排候选字

local verticalCandidateCollectionViewName = 'verticalCandidates';
local verticalCandidatePageUpButtonStyleName = 'verticalPageUpButtonStyle';
local verticalCandidatePageDownButtonStyleName = 'verticalPageDownButtonStyle';
local verticalCandidateReturnButtonStyleName = 'verticalReturnButtonStyle';
local verticalCandidateBackspaceButtonStyleName = 'verticalBackspaceButtonStyle';

// 纵向候选展开态：候选词列表占左侧大部分宽度，右侧是一列竖排的 4 个功能键
// （从上到下：返回 / 退格 / 下一页 / 上一页）。列宽固定，不随设备宽度变化；
// 按键之间不需要额外的间隔格，每个按键自己的 insets 就在相邻按键间留出间隙。
local verticalToolColumnStyleName = 'verticalToolColumnStyle';
local newVerticalToolColumnStyle = {
  [verticalToolColumnStyleName]: { size: { width: keyboardParams.verticalCandidateStyle.toolColumnWidth } },
};

local verticalToolButtonBackgroundStyleName = 'verticalToolButtonBackgroundStyle';
local newVerticalToolButtonBackgroundStyle(isDark) = {
  [verticalToolButtonBackgroundStyleName]: utils.newGeometryStyle({
    cornerRadius: keyboardParams.verticalCandidateStyle.toolButtonCornerRadius,
    insets: keyboardParams.verticalCandidateStyle.toolButtonInsets,
    normalColor: colors.systemButtonBackgroundColor,
    highlightColor: colors.systemButtonHighlightedBackgroundColor,
  }, isDark),
};

local verticalCandidatesLayout = [
  {
    HStack: {
      subviews: [
        {
          // 同级子项必须是同一种容器类型（这里统一用 VStack），否则元书会把整个区域渲染成空白。
          VStack: {
            subviews: [{ Cell: verticalCandidateCollectionViewName }],
          },
        },
        {
          VStack: {
            style: verticalToolColumnStyleName,
            subviews: [
              { Cell: verticalCandidateReturnButtonStyleName },
              { Cell: verticalCandidateBackspaceButtonStyleName },
              { Cell: verticalCandidatePageDownButtonStyleName },
              { Cell: verticalCandidatePageUpButtonStyleName },
            ],
          },
        },
      ],
    },
  },
];

// T9 纵向候选右侧「收回」键（见下方 newT9VerticalCandidatesOverrides）
local t9VerticalReturnColumnStyleName = 't9VerticalReturnColumnStyle';
local t9VerticalReturnButtonName = 't9VerticalReturnButton';
// 纵向候选竖屏行数
local t9VerticalPortraitRows = 6;

// T9 纵向候选展开态：顶部保留横向拼音音节栏，下方显示纵向候选词与底部功能键。
// 顶部三行与常态完全相同（同一组样式），展开/收起时音节栏不跳动。
local t9PinyinBarVerticalCandidatesRows = [
  {
    HStack: {
      style: t9PinyinRowStyleName,
      subviews: [{ Cell: t9HorizontalSymbolsName }],
    },
  },
  {
    HStack: {
      style: t9PinyinDividerRowStyleName,
      subviews: [{ Cell: t9PinyinDividerName }],
    },
  },
  {
    HStack: {
      style: t9PinyinDividerSpacerRowStyleName,
      subviews: [{ Cell: t9PinyinDividerSpacerName }],
    },
  },
  {
    HStack: {
      subviews: [
        {
          VStack: {
            subviews: [{ Cell: verticalCandidateCollectionViewName }],
          },
        },
        {
          // 与原生九键一致：右侧只保留一个「收回」键，位置、宽度与横向候选栏的展开键相同，
          // 高度等于候选词行，下方留空。
          VStack: {
            style: t9VerticalReturnColumnStyleName,
            subviews: [
              { Cell: t9VerticalReturnButtonName },
              { Cell: t9PinyinDividerSpacerName },
            ],
          },
        },
      ],
    },
  },
];
local t9PinyinBarVerticalCandidatesLayout = [{ VStack: { subviews: t9PinyinBarVerticalCandidatesRows } }];


local newVerticalCandidateCollectionStyle(isDark) = {
  [verticalCandidateCollectionViewName]:
    {
      type: 'verticalCandidates',
      insets: keyboardParams.verticalCandidateStyle.candidateCollectionStyle.insets,
      maxRows: keyboardParams.verticalCandidateStyle.candidateCollectionStyle.maxRows,
      maxColumns: keyboardParams.verticalCandidateStyle.candidateCollectionStyle.maxColumns,
      candidateStyle: 'verticalCandidateStyle',
    } +
    utils.extractColors(
      keyboardParams.verticalCandidateStyle.candidateCollectionStyle,
      [
        'separatorColor',
      ],
      isDark
    ),
  verticalCandidateStyle: newCandidateStyle(keyboardParams.candidateStyle { insets: { left: 6, right: 6, top: 4, bottom: 4 } }, isDark),
};


local newVerticalCandidatePageUpButtonStyle(isDark) = {
  [verticalCandidatePageUpButtonStyleName]:
    utils.newBackgroundStyle(style=verticalToolButtonBackgroundStyleName)
    + utils.newForegroundStyle(style=verticalCandidatePageUpButtonStyleName + 'ForegroundStyle')
    + {
      action: keyboardParams.verticalCandidateStyle.pageUpButton.action,
    },
  [verticalCandidatePageUpButtonStyleName + 'ForegroundStyle']:
    utils.newSystemImageStyle(keyboardParams.verticalCandidateStyle.pageUpButton, isDark),
};

local newVerticalCandidatePageDownButtonStyle(isDark) = {
  [verticalCandidatePageDownButtonStyleName]:
    utils.newBackgroundStyle(style=verticalToolButtonBackgroundStyleName)
    + utils.newForegroundStyle(style=verticalCandidatePageDownButtonStyleName + 'ForegroundStyle')
    + {
      action: keyboardParams.verticalCandidateStyle.pageDownButton.action,
    },
  [verticalCandidatePageDownButtonStyleName + 'ForegroundStyle']:
    utils.newSystemImageStyle(keyboardParams.verticalCandidateStyle.pageDownButton, isDark),
};


local newVerticalCandidateReturnButtonStyle(isDark) = {
  [verticalCandidateReturnButtonStyleName]:
    utils.newBackgroundStyle(style=verticalToolButtonBackgroundStyleName)
    + utils.newForegroundStyle(style=verticalCandidateReturnButtonStyleName + 'ForegroundStyle')
    + {
      action: keyboardParams.verticalCandidateStyle.returnButton.action,
    },
  [verticalCandidateReturnButtonStyleName + 'ForegroundStyle']:
    utils.newSystemImageStyle(keyboardParams.verticalCandidateStyle.returnButton, isDark),
};


local newVerticalCandidateBackspaceButtonStyle(isDark) = {
  [verticalCandidateBackspaceButtonStyleName]:
    utils.newBackgroundStyle(style=verticalToolButtonBackgroundStyleName)
    + utils.newForegroundStyle(style=verticalCandidateBackspaceButtonStyleName + 'ForegroundStyle')
    + {
      action: 'backspace',
    },
  [verticalCandidateBackspaceButtonStyleName + 'ForegroundStyle']:
    utils.newSystemImageStyle(
      {
        systemImageName: 'delete.left',
        normalColor: colors.toolbarButtonForegroundColor,
        highlightColor: colors.toolbarButtonHighlightedForegroundColor,
        fontSize: keyboardParams.verticalCandidateStyle.pageUpButton.fontSize,
      },
      isDark
    ),
};


// T9 纵向候选展开态：候选词每一行与横向候选栏的候选词行等高（candidatesRowHeight），
// 第一行正好落在横向候选词行的位置，展开 / 收起时第一行候选不会变高。
// 可用高度 = 候选词行 + 按键区高度，按行高整除出行数，余下的高度放在底部留白。
local newT9VerticalCandidatesOverrides(isDark=false, isPortrait=false) =
  local rowHeight = t9PinyinBarMetrics.candidatesRowHeight;
  local keyboardHeight = if isPortrait then keyboardParams.keyboard.height.iPhone.portrait else keyboardParams.keyboard.height.iPhone.landscape;
  local areaHeight = rowHeight + keyboardHeight;
  // 竖屏行数由 t9VerticalPortraitRows 指定（6 行时行高与横向候选词行相同）；横屏按行高整除（5 行）。
  // 行数 × 行高超出可用高度时，行高改为按可用高度平分。
  local rows = if isPortrait then t9VerticalPortraitRows else std.floor(areaHeight / rowHeight);
  local fitsNatural = rows * rowHeight <= areaHeight;
  local vRowHeight = if fitsNatural then rowHeight else areaHeight / rows;
  local bottomInset = if fitsNatural then areaHeight - rows * rowHeight else 0;
  // 16pt 候选文字的行高约 19pt；上下留白让单元格自然高度正好等于 vRowHeight
  local cellPaddingY = (vRowHeight - 19) / 2;
  {
    // 行间横向分隔线与拼音栏下方的分隔线同色
    [verticalCandidateCollectionViewName]+: {
      insets: { top: 0, left: 0, right: 0, bottom: bottomInset },
      maxRows: rows,
    } + utils.setColor('separatorColor', colors.t9PinyinDividerColor, isDark),
    // 每个候选单元格上下留白 =（行高 − 文字行高）÷ 2，单元格自然高度正好等于行高，
    // 无论元书按行数平分还是按内容撑开，每一行都和第一行一样高。
    verticalCandidateStyle+: { insets: { left: 6, right: 6, top: cellPaddingY, bottom: cellPaddingY } },
    [t9VerticalReturnColumnStyleName]: { size: { width: 44 } },
    [t9VerticalReturnButtonName]: {
      size: { height: rowHeight },
      action: keyboardParams.verticalCandidateStyle.returnButton.action,
      foregroundStyle: t9VerticalReturnButtonName + 'ForegroundStyle',
    },
    // 无底色，向上箭头，字号 17
    [t9VerticalReturnButtonName + 'ForegroundStyle']:
      utils.newSystemImageStyle(
        keyboardParams.verticalCandidateStyle.returnButton { fontSize: 17 },
        isDark
      ),
    // 展开键左侧竖向分隔线：宽 0.5（2 倍屏 1 像素），上下各留 10，颜色与拼音栏下方的横向分隔线相同
    [t9ExpandButtonDividerName]: {
      size: { width: t9PinyinBarMetrics.dividerHeight },
      action: 'none',
      backgroundStyle: t9ExpandButtonDividerName + 'BackgroundStyle',
    },
    [t9ExpandButtonDividerName + 'BackgroundStyle']: utils.newGeometryStyle({
      insets: { top: 10, bottom: 10 },
      normalColor: colors.t9PinyinDividerColor,
      highlightColor: colors.t9PinyinDividerColor,
    }, isDark),
  };

// 常态工具栏（toolbarLayout）默认为空；九键、数字键盘、26 键在各自的 new() 里叠加
// toolbarLayout(showDivider) / toolbarButtons(isDark, withHint)（见上面「常态工具栏」）。
local newToolbar(isDark=false, params={}, withT9PinyinBar=false, isPortrait=false) =
  {
    // T9 拼音键盘需要更高的工具栏，容纳音节候选栏 + 分隔线 + 间隔 + 候选词栏；
    // 高度直接取各行之和，保证常态下各行不被压缩。
    toolbarHeight: if withT9PinyinBar then t9PinyinBarTotalHeight else keyboardParams.toolbar.height,
    toolbarStyle: utils.newBackgroundStyle(style=toolbarBackgroundStyleName),
    // toolbarLayout 是“空闲态”（没有候选字时）实际显示的内容；horizontalCandidatesLayout
    // 只有在真的出现候选字时才会盖上来（见官方文档）。26 键没有 RIME 候选，
    // horizontalCandidatesLayout 永远不会触发，所以功能图标必须放在 toolbarLayout 里，
    // 不能放在 horizontalCandidatesLayout（这也是图标工具栏之前完全空白的根本原因）。
    toolbarLayout: {},
    horizontalCandidatesStyle:
      (if withT9PinyinBar
       then { insets: t9PinyinBarContainerInsets }
       else utils.extractProperties(keyboardParams.horizontalCandidateStyle + params, ['insets']))
      {
        backgroundStyle: horizontalCandidateBackgroundStyleName,
      },
    // 打字出现候选时始终用原始布局（不带设置按钮），避免遮挡拼音音节栏和候选词栏。
    horizontalCandidatesLayout:
      if withT9PinyinBar then t9PinyinBarLayout
      else horizontalCandidatesLayout,
    verticalCandidatesStyle:
      // T9 展开态与常态使用同一套容器内边距，顶部音节栏位置保持一致
      (if withT9PinyinBar
       then { insets: t9PinyinBarContainerInsets }
       else utils.extractProperties(keyboardParams.verticalCandidateStyle + params, ['insets']))
      {
        backgroundStyle: verticalCandidateBackgroundStyleName,
      },
    // 展开候选时同样始终用原始布局（不带设置按钮）。
    verticalCandidatesLayout:
      if withT9PinyinBar then t9PinyinBarVerticalCandidatesLayout
      else verticalCandidatesLayout,
    candidateContextMenu: [
      // TODO: 长按候选字菜单
      // {
      //   name: '空格',
      //   action: 'space',
      // },
    ],
  }
  + newHorizontalCandidatesCollectionView(isDark)
  + newExpandButton(isDark)
  + (if withT9PinyinBar then newT9PinyinBar(isDark, isPortrait) else {})
  + newVerticalCandidateCollectionStyle(isDark)
  + newVerticalCandidatePageUpButtonStyle(isDark)
  + newVerticalCandidatePageDownButtonStyle(isDark)
  + newVerticalCandidateReturnButtonStyle(isDark)
  + newVerticalCandidateBackspaceButtonStyle(isDark)
  + newVerticalToolButtonBackgroundStyle(isDark)
  + newVerticalToolColumnStyle
  + (if withT9PinyinBar then newT9VerticalCandidatesOverrides(isDark, isPortrait) else {});

// 导出
{
  new: newToolbar,
  // 九键专用：常态工具栏（分隔线常显），由 PinyinPortrait / PinyinLandscape 叠加使用
  t9IdleToolbarLayout: t9IdleToolbarLayout,
  // 常态工具栏（8 个图标），九键、数字键盘、26 键共用
  toolbarLayout: newToolbarLayout,
  toolbarButtons: newToolbarButtons,
}

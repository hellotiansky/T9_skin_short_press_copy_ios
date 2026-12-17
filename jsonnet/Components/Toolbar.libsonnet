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

// MARK: - T9 工具栏左侧「元书设置」按钮
// 仅用于 T9 拼音键盘（Numeric 复用同一套工具栏高度，但不带这个按钮，详见 newToolbar 的
// showSettingsButton 开关）。点击打开元书输入法内置的「键盘菜单」页面（符号栏/切换输入法/
// Emoji/方案切换/常用语/剪贴板/脚本/设置…的图标网格），对应官方 shortcut `#keyboardMenu`。
local t9SettingsButtonName = 't9SettingsButton';
local newT9SettingsButton(isDark) = {
  [t9SettingsButtonName]: {
    // 固定宽度，与九键左列（123/#@¥/ABC）的宽度比例一致，让按钮水平位置对齐 "123" 键。
    size: { width: { percentage: 0.17 } },
    // 背景用工具栏底色（keyboardBackgroundStyleName，几乎透明，透出系统键盘底色），
    // 不用字母键那种白色/灰色按键色块，让图标与工具栏融为一体，不像九键那样突出一个按钮块。
    backgroundStyle: basicStyle.keyboardBackgroundStyleName,
    foregroundStyle: t9SettingsButtonName + 'ForegroundStyle',
    action: { shortcut: '#keyboardMenu' },
  },
  [t9SettingsButtonName + 'ForegroundStyle']: utils.newSystemImageStyle({
    systemImageName: 'circle.grid.3x3',
    // 图标在格内靠左，比居中更贴近键盘左边缘（x 为 0.5 即居中；按键可点范围不变）
    center: { x: 0.35, y: 0.5 },
    normalColor: colors.toolbarButtonForegroundColor,
    highlightColor: colors.toolbarButtonHighlightedForegroundColor,
    // 按钮所在行与横向候选区同高（40pt，与 expandButton 一致），图标用标准工具栏图标字号。
    fontSize: fonts.toolbarButtonImageFontSize,
  }, isDark),
};

// MARK: - T9 工具栏右侧「收起键盘」按钮
// 仅用于 T9 拼音键盘常态工具栏，与左侧「元书设置」按钮对称。点击收起键盘（标准动作
// dismissKeyboard）。位于分隔线下方候选词占位行的最右侧，水平对齐下方的九键右列
// （退格/😊重输/换行，同样是 narrowVStackStyle，宽度比例 0.17）。
local t9DismissButtonName = 't9DismissButton';
local newT9DismissButton(isDark) = {
  [t9DismissButtonName]: {
    // 固定宽度，与九键右列（退格/😊/换行）的宽度比例一致，让按钮水平位置对齐右列。
    size: { width: { percentage: 0.17 } },
    // 背景同样用工具栏底色，与左侧设置按钮风格一致。
    backgroundStyle: basicStyle.keyboardBackgroundStyleName,
    foregroundStyle: t9DismissButtonName + 'ForegroundStyle',
    action: 'dismissKeyboard',
  },
  [t9DismissButtonName + 'ForegroundStyle']: utils.newSystemImageStyle({
    systemImageName: 'keyboard.chevron.compact.down',
    // 图标在格内靠右，比居中更贴近键盘右边缘（x 为 0.5 即居中；按键可点范围不变）
    center: { x: 0.65, y: 0.5 },
    normalColor: colors.toolbarButtonForegroundColor,
    highlightColor: colors.toolbarButtonHighlightedForegroundColor,
    fontSize: fonts.toolbarButtonImageFontSize,
  }, isDark),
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
// 带左侧「元书设置」+ 右侧「收起键盘」按钮的常态工具栏：只把第 4 行（候选词占位行，40pt，
// 位于分隔线下方、紧贴键盘按键区上方）换成「左按钮 + 透明占位 + 右按钮」，
// 左按钮水平对齐下方的「123」键，右按钮水平对齐下方的右列（退格/😊/换行）；
// 中间占位格不设宽度，自动填满两个按钮之间剩余的空间。
// 第 1~3 行（拼音音节占位、分隔线、间隔）与常态完全一致，分隔线仍是整行单一 Cell，
// 横向贯穿整个键盘宽度，不会被按钮打断成两段。
// 仅用于常态；打字出现候选（horizontalCandidatesLayout）和展开候选
// （verticalCandidatesLayout）时都不使用这两个按钮，避免遮挡拼音音节栏和候选词栏。
local t9IdleToolbarLastRowWithSettings = {
  HStack: {
    style: t9HorizontalCandidatesRowStyleName,
    subviews: [
      { Cell: t9SettingsButtonName },
      { Cell: t9PinyinDividerSpacerName },
      { Cell: t9DismissButtonName },
    ],
  },
};
local t9IdleToolbarLayoutWithSettings = [
  { VStack: { subviews: t9IdleToolbarRows[0:3] + [t9IdleToolbarLastRowWithSettings] } },
];

// MARK: - 26 键顶部功能工具栏
// 26 键字母区上方原本预留了与 T9/数字键盘对齐高度的空白区域（预编辑区 25 + 工具栏 78，
// 工具栏内部由“拼音音节行(36) + 分隔线(0.5) + 间隔(1.5) + 候选词行(40)”组成，
// 26 键没有拼音候选，这块区域一直是空白）。
// 这里复用候选词行（40pt，紧贴 QWERTY 上方）放 10 个功能图标按钮，
// 上面三行继续留空（复用 t9PinyinDividerSpacerName，不显示分隔线），
// 总高度与原来完全一致，不影响三种键盘的切换高度。
// 原来挂在字母键下滑手势上的这 10 个功能已从 Constants/Keyboard.libsonnet 中移除，
// 全部改由这个工具栏触发。
// 图标改用 iPhone 系统自带的 SF Symbols（systemImageName），不再用离线转出的 PNG：
// 颜色直接走 colors.toolbarButtonForegroundColor（= labelColor.primary，浅色黑/深色白），
// 与键盘里其它系统功能键（展开按钮、纵向候选的翻页/回车/删除键）配色完全一致，
// 随主题自动变化，不会出现图标和背景同色看不见的问题。
// 从左到右：行首、TAB、全选、剪切、复制、粘贴、清空、撤销、换行、行尾
local functionToolbarIcons = [
  { name: 'funcLineStartButton', systemImageName: 'arrow.left.to.line', action: { shortcut: '#行首' }, hintText: '行首' },
  { name: 'funcTabButton', systemImageName: 'increase.indent', action: 'tab', hintText: 'Tab' },
  { name: 'funcSelectAllButton', systemImageName: 'doc.viewfinder.fill', action: { shortcut: '#selectText' }, hintText: '全选' },
  { name: 'funcCutButton', systemImageName: 'scissors', action: { shortcut: '#cut' }, hintText: '剪切' },
  { name: 'funcCopyButton', systemImageName: 'doc.on.doc.fill', action: { shortcut: '#copy' }, hintText: '复制' },
  { name: 'funcPasteButton', systemImageName: 'arrow.down.doc.fill', action: { shortcut: '#paste' }, hintText: '粘贴' },
  { name: 'funcClearButton', systemImageName: 'trash.fill', action: { shortcut: '#deleteText' }, hintText: '清空' },
  { name: 'funcUndoButton', systemImageName: 'arrow.uturn.left.square.fill', action: { shortcut: '#undo' }, hintText: '撤销' },
  { name: 'funcNewlineButton', systemImageName: 'return.left', action: { shortcut: '#换行' }, hintText: '换行' },
  { name: 'funcLineEndButton', systemImageName: 'arrow.right.to.line', action: { shortcut: '#行尾' }, hintText: '行尾' },
];

// 功能图标按钮的背景直接复用字母键同一套背景样式（basicStyle.alphabeticButtonBackgroundStyleName），
// 颜色、圆角、按下反馈都与常规按键完全一致（浅色白底 / 深色灰底），
// 每个图标自成一个独立的键帽色块，彼此之间有留白区分，整体看起来统一协调。
// 这个样式已经在 AlphabeticKeyboard.libsonnet 的 new() 里生成过，这里只是引用名字，不用再定义一次。

// 按下气泡（hintStyle）：手指按下图标按钮时弹出一个小气泡显示文字说明，
// 松手或长按面板弹出时自动消失；是否显示受元书 App 内「按键提示」总开关控制，
// 皮肤这边只需要按官方文档挂好 hintStyle 字段即可。
// 气泡背景复用字母键长按气泡同一套背景样式（alphabeticHintBackgroundStyle），
// 和键盘其它气泡保持一致的圆角、底色；文字颜色复用标准气泡文字色。
local functionToolbarHintSize = { width: 56, height: 40 };
local newFunctionToolbarHints(isDark=false) =
  std.foldl(
    function(acc, icon)
      acc + {
        [icon.name + 'HintStyle']: {
          size: functionToolbarHintSize,
          backgroundStyle: basicStyle.alphabeticHintBackgroundStyleName,
          foregroundStyle: icon.name + 'HintForegroundStyle',
        },
        [icon.name + 'HintForegroundStyle']: utils.newTextStyle({
          text: icon.hintText,
          fontSize: fonts.toolbarButtonTextFontSize,
          fontWeight: 'medium',
          normalColor: colors.standardCalloutForegroundColor,
        }, isDark),
      },
    functionToolbarIcons,
    {}
  );

local newFunctionToolbarButtons(isDark=false) =
  std.foldl(
    function(acc, icon)
      acc + {
        [icon.name]: {
          backgroundStyle: basicStyle.alphabeticButtonBackgroundStyleName,
          foregroundStyle: icon.name + 'ForegroundStyle',
          hintStyle: icon.name + 'HintStyle',
          action: icon.action,
        },
        [icon.name + 'ForegroundStyle']: utils.newSystemImageStyle({
          systemImageName: icon.systemImageName,
          normalColor: colors.toolbarButtonForegroundColor,
          highlightColor: colors.toolbarButtonHighlightedForegroundColor,
          fontSize: fonts.toolbarButtonImageFontSize,
        }, isDark),
      },
    functionToolbarIcons,
    {}
  ) + newFunctionToolbarHints(isDark);

// 顶部音节占位行（原本完全空白，与 T9 同款占位格）左右两端放「元书设置」「收起键盘」，
// 与 T9 拼音键盘工具栏左右按钮完全复用同一套按钮定义（t9SettingsButton / t9DismissButton），
// 中间透明占位格自动填满剩余空间；下方候选词占位行仍是原来的 10 个编辑功能图标，不受影响。
local functionToolbarLayout = [
  {
    VStack: {
      subviews: [
        {
          HStack: {
            style: t9PinyinRowStyleName,
            subviews: [{ Cell: t9SettingsButtonName }, { Cell: t9PinyinDividerSpacerName }, { Cell: t9DismissButtonName }],
          },
        },
        { HStack: { style: t9PinyinDividerRowStyleName, subviews: [{ Cell: t9PinyinDividerSpacerName }] } },
        { HStack: { style: t9PinyinDividerSpacerRowStyleName, subviews: [{ Cell: t9PinyinDividerSpacerName }] } },
        {
          HStack: {
            style: t9HorizontalCandidatesRowStyleName,
            subviews: [{ Cell: icon.name } for icon in functionToolbarIcons],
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

// useFunctionIconBar=true：仅用于 26 键字母键盘，复用 withT9PinyinBar 撑起来的高度，
// 但把横向候选区的内容换成 10 个功能图标按钮（见上面 functionToolbarLayout）。
// 纵向候选相关的样式仍按 T9 的结构生成，但 26 键没有展开按钮，实际不会被触发。
// showSettingsButton=true：仅用于 T9 拼音键盘，在工具栏左侧加一列「元书设置」按钮
// （见上面 t9SettingsButtonName / t9IdleToolbarLayoutWithSettings），但只在常态
// （未打字、没有候选）工具栏生效；打字出现候选和展开候选时仍用原来的布局，不带按钮，
// 避免遮挡拼音音节栏和候选词栏。Numeric 键盘复用同一套 withT9PinyinBar 高度但不传
// 这个参数，所以不会带这个按钮。
local newToolbar(isDark=false, params={}, withT9PinyinBar=false, isPortrait=false, useFunctionIconBar=false, showSettingsButton=false) =
  {
    // T9 拼音键盘需要更高的工具栏，容纳音节候选栏 + 分隔线 + 间隔 + 候选词栏；
    // 高度直接取各行之和，保证常态下各行不被压缩。
    toolbarHeight: if withT9PinyinBar then t9PinyinBarTotalHeight else keyboardParams.toolbar.height,
    toolbarStyle: utils.newBackgroundStyle(style=toolbarBackgroundStyleName),
    // toolbarLayout 是“空闲态”（没有候选字时）实际显示的内容；horizontalCandidatesLayout
    // 只有在真的出现候选字时才会盖上来（见官方文档）。26 键没有 RIME 候选，
    // horizontalCandidatesLayout 永远不会触发，所以功能图标必须放在 toolbarLayout 里，
    // 不能放在 horizontalCandidatesLayout（这也是图标工具栏之前完全空白的根本原因）。
    toolbarLayout: if useFunctionIconBar then functionToolbarLayout else {},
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
  + (if useFunctionIconBar then newFunctionToolbarButtons(isDark) else {})
  + (if withT9PinyinBar then newT9VerticalCandidatesOverrides(isDark, isPortrait) else {})
  // 「元书设置」「收起键盘」不设点按气泡
  + (if showSettingsButton then newT9SettingsButton(isDark) + newT9DismissButton(isDark) else {});

// 导出
{
  new: newToolbar,
  // 九键专用：常态工具栏（分隔线常显），由 PinyinPortrait / PinyinLandscape 叠加使用
  t9IdleToolbarLayout: t9IdleToolbarLayout,
  // 九键专用：带左侧「元书设置」按钮的常态工具栏，由 PinyinPortrait / PinyinLandscape 使用
  t9IdleToolbarLayoutWithSettings: t9IdleToolbarLayoutWithSettings,
}

local fonts = import '../Constants/Fonts.libsonnet';
local params = import '../Constants/Keyboard.libsonnet';
local basicStyle = import 'BasicStyle.libsonnet';
local preedit = import 'Preedit.libsonnet';
local toolbar = import 'Toolbar.libsonnet';
local utils = import 'Utils.libsonnet';
local colors = import '../Constants/Colors.libsonnet';


// 上滑角标（数字）：键面正上方居中
local topBadgeLabelUpParams = {
  center: {
    x: 0.5,
    y: 0.18,
  },
  fontSize: fonts.iPhone.button.doubleLabelSmallFontSize,
};

// 下滑提示（行首 / 复制 …）：键面正下方居中，与上方角标对称
local bottomLabelDownParams = {
  center: {
    x: 0.5,
    y: 0.82,
  },
  fontSize: fonts.iPhone.button.doubleLabelSmallFontSize,
};

local createTopBadgeForegroundStyle(isDark, params={}) = {
  [params.name + 'BadgeForegroundStyle']:
    basicStyle.newAlphabeticButtonSwipeForegroundStyle(isDark, params.params + topBadgeLabelUpParams),
};

// 有 swipeDownText（文字）或 swipeDownSystemImageName（图标）时才把下滑提示样式加进 foregroundStyle
// （没有下滑功能的键不显示下方小字）
local hasSwipeDownLabel(p) =
  std.objectHas(p, 'swipeDownText') || std.objectHas(p, 'swipeDownSystemImageName');

local swipeDownLabelStyleNames(button) =
  if hasSwipeDownLabel(button.params) then [button.name + 'SwipeDownForegroundStyle'] else [];

// 生成下滑提示样式：优先用图标（如 Tab），否则用文字
local createSwipeDownLabelForegroundStyle(isDark, params={}) =
  if hasSwipeDownLabel(params.params) then {
    [params.name + 'SwipeDownForegroundStyle']:
      basicStyle.newAlphabeticButtonSwipeForegroundStyle(
        isDark,
        (
          if std.objectHas(params.params, 'swipeDownSystemImageName') then
            { systemImageName: params.params.swipeDownSystemImageName }
          else
            { text: params.params.swipeDownText }
        )
        + bottomLabelDownParams
      ),
  } else {};

local createButtonForegroundStyle(isDark, params={}) = {
  [params.name + 'ForegroundStyle']:
    basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.params),
};

// 「1」键长按符号网格：苹果原生九键「，。？！」效果（字段 hintSymbolsGridStyle，写法取自元书官方皮肤示例）。
// 手指按住不移动松手＝按钮自身的点击动作（逗号）；拖到其他格子松手＝输入该格子的符号，替换掉逗号。
local newT9OneButtonSymbolsGrid(isDark) = {
  t9OneButtonGridStyle: {
    backgroundStyle: basicStyle.alphabeticHintBackgroundStyleName,
    selectedBackgroundStyle: 't9OneButtonGridSelectedStyle',
    insets: { top: 4, left: 4, right: 4, bottom: 4 },
    size: { width: 32, height: 38 },
    spacing: { horizontal: 2, vertical: 2 },
    moveStep: { horizontal: 24, vertical: 24 },
    moveThreshold: 8,
    offset: { x: 0, y: 0 },
    // 预选中第 0 格（逗号），与按钮自身默认点击动作一致
    selected: { col: 0, row: 0 },
    symbolRows: [
      ['t9OneButtonGridCell0', 't9OneButtonGridCell1', 't9OneButtonGridCell2', 't9OneButtonGridCell3'],
    ],
  },
  t9OneButtonGridSelectedStyle: utils.newGeometryStyle({
    cornerRadius: 6,
    normalColor: colors.blueButtonBackgroundColor,
    highlightColor: colors.blueButtonBackgroundColor,
  }, isDark),
  t9OneButtonGridCell0: { action: { symbol: '，' }, foregroundStyle: 't9OneButtonGridCell0Label' },
  t9OneButtonGridCell0Label: utils.newTextStyle({
    text: '，', fontSize: 18, normalColor: colors.standardCalloutForegroundColor, highlightColor: colors.standardCalloutForegroundColor,
  }, isDark),
  t9OneButtonGridCell1: { action: { symbol: '。' }, foregroundStyle: 't9OneButtonGridCell1Label' },
  t9OneButtonGridCell1Label: utils.newTextStyle({
    text: '。', fontSize: 18, normalColor: colors.standardCalloutForegroundColor, highlightColor: colors.standardCalloutForegroundColor,
  }, isDark),
  t9OneButtonGridCell2: { action: { symbol: '？' }, foregroundStyle: 't9OneButtonGridCell2Label' },
  t9OneButtonGridCell2Label: utils.newTextStyle({
    text: '？', fontSize: 18, normalColor: colors.standardCalloutForegroundColor, highlightColor: colors.standardCalloutForegroundColor,
  }, isDark),
  t9OneButtonGridCell3: { action: { symbol: '#' }, foregroundStyle: 't9OneButtonGridCell3Label' },
  t9OneButtonGridCell3Label: utils.newTextStyle({
    text: '#', fontSize: 18, normalColor: colors.standardCalloutForegroundColor, highlightColor: colors.standardCalloutForegroundColor,
  }, isDark),
};

// T9 “1”键在打字（有预编辑）时显示“分隔”：由 Keyboard.libsonnet 中 t9OneButton 的 preediting 改写块引用
local t9OneButtonPreeditStyles(isDark) = {
  t9OneButtonPreeditForegroundStyle:
    basicStyle.newAlphabeticButtonForegroundStyle(isDark, {
      text: '分隔',
      fontSize: fonts.t9ButtonTextFontSize,
    }),
};

// 半宽 VStack 宽度样式
local halfVStackStyle = {
  local this = self,
  name: 'halfVStackStyle',
  style: {
    [this.name]: {
      size: {
        width: { percentage: 0.45 },
      },
    },
  },
};

// 窄 VStack 宽度样式
local narrowVStackStyle = {
  local this = self,
  name: 'narrowVStackStyle',
  style: {
    [this.name]: {
      size: {
        width: { percentage: 0.17 },
      },
    },
  },
};

// 宽 VStack 宽度样式
local wideVStackStyle = {
  local this = self,
  name: 'wideVStackStyle',
  style: {
    [this.name]: {
      size: {
        width: { percentage: 0.22 },
      },
    },
  },
};

// 9 键布局
local alphabeticKeyboardLayout = {
  keyboardLayout: [

    {
      VStack: {
        style: halfVStackStyle.name,
        subviews: [
          {
            VStack: {
              style: narrowVStackStyle.name,
              subviews: [
                {
                  Cell: params.keyboard.t9SymbolsCollection.name,
                },
              ],
            },
          },
          {
            VStack: {
              subviews: [
                {
                  Cell: params.keyboard.t9CandidatesCollection.name,
                },
              ],
            },
          },
        ],
      },
    },

    // 中间留白
    {
      VStack: {
      },
    },

    // 左半侧数字键盘
    {
      VStack: {
        style: halfVStackStyle.name,
        subviews: [
          {
            VStack: {
              style: narrowVStackStyle.name,
              subviews: [
                {
                  Cell: params.keyboard.t9SymbolsCollection.name,
                },
                {
                  Cell: params.keyboard.symbolicButton.name,
                },
              ],
            },
          },
          {
            VStack: {
              subviews: [
                {
                  HStack: {
                    subviews: [
                      {
                        Cell: params.keyboard.t9OneButton.name,
                      },
                      {
                        Cell: params.keyboard.t9TwoButton.name,
                      },
                      {
                        Cell: params.keyboard.t9ThreeButton.name,
                      },
                    ],
                  },
                },
                {
                  HStack: {
                    subviews: [
                      {
                        Cell: params.keyboard.t9FourButton.name,
                      },
                      {
                        Cell: params.keyboard.t9FiveButton.name,
                      },
                      {
                        Cell: params.keyboard.t9SixButton.name,
                      },
                    ],
                  },
                },
                {
                  HStack: {
                    subviews: [
                      {
                        Cell: params.keyboard.t9SevenButton.name,
                      },
                      {
                        Cell: params.keyboard.t9EightButton.name,
                      },
                      {
                        Cell: params.keyboard.t9NineButton.name,
                      },
                    ],
                  },
                },
                {
                  HStack: {
                    subviews: [
                      {
                        Cell: params.keyboard.numericButton.name,
                      },
                      {
                        Cell: params.keyboard.spaceButton.name,
                      },
                      {
                        Cell: params.keyboard.alphabeticButton.name,
                      },
                    ],
                  },
                },
              ],
            },
          },
          {
            VStack: {
              style: narrowVStackStyle.name,
              subviews: [
                {
                  Cell: params.keyboard.backspaceButton.name,
                },
                {
                  Cell: params.keyboard.t9RestInputButton.name,
                },
                {
                  Cell: params.keyboard.t9ZeroButton.name,
                },
                {
                  Cell: params.keyboard.enterButton.name,
                },
              ],
            },
          },
        ],

      },
    },

  ],
};


local newKeyLayout(isDark=false, isPortrait=false) =

  local keyboardHeight = if isPortrait then params.keyboard.height.iPhone.portrait else params.keyboard.height.iPhone.landscape;

  {
    keyboardHeight: keyboardHeight,
    keyboardStyle: utils.newBackgroundStyle(style=basicStyle.keyboardBackgroundStyleName),
  }

  + alphabeticKeyboardLayout

  + {
    // 集合视图定义
    [params.keyboard.t9SymbolsCollection.name]: {

    } + params.keyboard.t9SymbolsCollection.params,
  }

  + {
    // 集合视图定义
    [params.keyboard.t9CandidatesCollection.name]: {

    } + params.keyboard.t9CandidatesCollection.params,
  }


  + basicStyle.newAlphabeticButton(
    params.keyboard.t9OneButton.name,
    isDark,
    params.keyboard.t9OneButton.params
    {
      foregroundStyleName: [
        params.keyboard.t9OneButton.name + 'ForegroundStyle',
        params.keyboard.oneButton.name + 'BadgeForegroundStyle',
      ] + swipeDownLabelStyleNames(params.keyboard.t9OneButton),
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.t9OneButton {
          params: params.keyboard.t9OneButton.params {
            fontSize: fonts.t9ButtonLandscapeTextFontSize,
          },
        })
        + createTopBadgeForegroundStyle(isDark, params.keyboard.oneButton)
        + createSwipeDownLabelForegroundStyle(isDark, params.keyboard.t9OneButton),
    },
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.t9TwoButton.name,
    isDark,
    params.keyboard.t9TwoButton.params
    {
      foregroundStyleName: [
        params.keyboard.t9TwoButton.name + 'ForegroundStyle',
        params.keyboard.twoButton.name + 'BadgeForegroundStyle',
      ] + swipeDownLabelStyleNames(params.keyboard.t9TwoButton),
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.t9TwoButton {
          params: params.keyboard.t9TwoButton.params {
            fontSize: fonts.t9ButtonLandscapeTextFontSize,
          },
        })
        + createTopBadgeForegroundStyle(isDark, params.keyboard.twoButton)
        + createSwipeDownLabelForegroundStyle(isDark, params.keyboard.t9TwoButton),
    },
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.t9ThreeButton.name,
    isDark,
    params.keyboard.t9ThreeButton.params
    {
      foregroundStyleName: [
        params.keyboard.t9ThreeButton.name + 'ForegroundStyle',
        params.keyboard.threeButton.name + 'BadgeForegroundStyle',
      ] + swipeDownLabelStyleNames(params.keyboard.t9ThreeButton),
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.t9ThreeButton {
          params: params.keyboard.t9ThreeButton.params {
            fontSize: fonts.t9ButtonLandscapeTextFontSize,
          },
        })
        + createTopBadgeForegroundStyle(isDark, params.keyboard.threeButton)
        + createSwipeDownLabelForegroundStyle(isDark, params.keyboard.t9ThreeButton),
    },
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.t9FourButton.name,
    isDark,
    params.keyboard.t9FourButton.params
    {
      foregroundStyleName: [
        params.keyboard.t9FourButton.name + 'ForegroundStyle',
        params.keyboard.fourButton.name + 'BadgeForegroundStyle',
      ] + swipeDownLabelStyleNames(params.keyboard.t9FourButton),
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.t9FourButton {
          params: params.keyboard.t9FourButton.params {
            fontSize: fonts.t9ButtonLandscapeTextFontSize,
          },
        })
        + createTopBadgeForegroundStyle(isDark, params.keyboard.fourButton)
        + createSwipeDownLabelForegroundStyle(isDark, params.keyboard.t9FourButton),
    },
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.t9FiveButton.name,
    isDark,
    params.keyboard.t9FiveButton.params
    {
      foregroundStyleName: [
        params.keyboard.t9FiveButton.name + 'ForegroundStyle',
        params.keyboard.fiveButton.name + 'BadgeForegroundStyle',
      ] + swipeDownLabelStyleNames(params.keyboard.t9FiveButton),
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.t9FiveButton {
          params: params.keyboard.t9FiveButton.params {
            fontSize: fonts.t9ButtonLandscapeTextFontSize,
          },
        })
        + createTopBadgeForegroundStyle(isDark, params.keyboard.fiveButton)
        + createSwipeDownLabelForegroundStyle(isDark, params.keyboard.t9FiveButton),
    },
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.t9SixButton.name,
    isDark,
    params.keyboard.t9SixButton.params
    {
      foregroundStyleName: [
        params.keyboard.t9SixButton.name + 'ForegroundStyle',
        params.keyboard.sixButton.name + 'BadgeForegroundStyle',
      ] + swipeDownLabelStyleNames(params.keyboard.t9SixButton),
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.t9SixButton {
          params: params.keyboard.t9SixButton.params {
            fontSize: fonts.t9ButtonLandscapeTextFontSize,
          },
        })
        + createTopBadgeForegroundStyle(isDark, params.keyboard.sixButton)
        + createSwipeDownLabelForegroundStyle(isDark, params.keyboard.t9SixButton),
    },
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.t9SevenButton.name,
    isDark,
    params.keyboard.t9SevenButton.params
    {
      foregroundStyleName: [
        params.keyboard.t9SevenButton.name + 'ForegroundStyle',
        params.keyboard.sevenButton.name + 'BadgeForegroundStyle',
      ] + swipeDownLabelStyleNames(params.keyboard.t9SevenButton),
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.t9SevenButton {
          params: params.keyboard.t9SevenButton.params {
            fontSize: fonts.t9ButtonLandscapeTextFontSize,
          },
        })
        + createTopBadgeForegroundStyle(isDark, params.keyboard.sevenButton)
        + createSwipeDownLabelForegroundStyle(isDark, params.keyboard.t9SevenButton),
    },
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.t9EightButton.name,
    isDark,
    params.keyboard.t9EightButton.params
    {
      foregroundStyleName: [
        params.keyboard.t9EightButton.name + 'ForegroundStyle',
        params.keyboard.eightButton.name + 'BadgeForegroundStyle',
      ] + swipeDownLabelStyleNames(params.keyboard.t9EightButton),
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.t9EightButton {
          params: params.keyboard.t9EightButton.params {
            fontSize: fonts.t9ButtonLandscapeTextFontSize,
          },
        })
        + createTopBadgeForegroundStyle(isDark, params.keyboard.eightButton)
        + createSwipeDownLabelForegroundStyle(isDark, params.keyboard.t9EightButton),
    },
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.t9NineButton.name,
    isDark,
    params.keyboard.t9NineButton.params
    {
      foregroundStyleName: [
        params.keyboard.t9NineButton.name + 'ForegroundStyle',
        params.keyboard.nineButton.name + 'BadgeForegroundStyle',
      ] + swipeDownLabelStyleNames(params.keyboard.t9NineButton),
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.t9NineButton {
          params: params.keyboard.t9NineButton.params {
            fontSize: fonts.t9ButtonLandscapeTextFontSize,
          },
        })
        + createTopBadgeForegroundStyle(isDark, params.keyboard.nineButton)
        + createSwipeDownLabelForegroundStyle(isDark, params.keyboard.t9NineButton),
    },
    needHint=false
  )

  // 0 键使用与空格键一致的字母键背景色，统一风格
  + basicStyle.newSystemButton(
    params.keyboard.t9ZeroButton.name,
    isDark,
    {
      backgroundStyle: basicStyle.alphabeticButtonBackgroundStyleName,
    } + params.keyboard.t9ZeroButton.params
  )

  + basicStyle.newSystemButton(
    params.keyboard.symbolicButton.name,
    isDark,
    {
      size: { height: '1/4' },
    } + params.keyboard.symbolicButton.params
  )

  + basicStyle.newSystemButton(
    params.keyboard.numericButton.name,
    isDark,
    {
      size: {
        width: { percentage: 0.2 },
      },
    } + params.keyboard.numericButton.params
  )

  + basicStyle.newSystemButton(
    params.keyboard.spaceButton.name,
    isDark,
    params.keyboard.spaceButton.params
  )

  // 删除键：上滑清空、下滑撤销（只用于九键）。键面只保留删除图标，不显示「清空」「撤销」角标，
  // 滑动时由下方的气泡提示（与 26 键删除键一致）。
  + basicStyle.newSystemButton(
    params.keyboard.t9BackspaceButton.name,
    isDark,
    params.keyboard.t9BackspaceButton.params,
  )

  // 九键删除键气泡：上滑弹「清空」、下滑弹「撤销」，点按不弹气泡（与 26 键删除键同一写法）。
  // 气泡底色作为滑动前景数组的第一层，hintStyle 本身不设 backgroundStyle / foregroundStyle。
  + {
    [params.keyboard.t9BackspaceButton.name]+: {
      hintStyle: params.keyboard.t9BackspaceButton.name + 'HintStyle',
    },
    [params.keyboard.t9BackspaceButton.name + 'HintStyle']: {
      size: { width: 60, height: 50 },
      swipeUpForegroundStyle: [
        basicStyle.alphabeticHintBackgroundStyleName,
        params.keyboard.t9BackspaceButton.name + 'SwipeUpHintForegroundStyle',
      ],
      swipeDownForegroundStyle: [
        basicStyle.alphabeticHintBackgroundStyleName,
        params.keyboard.t9BackspaceButton.name + 'SwipeDownHintForegroundStyle',
      ],
    },
    [params.keyboard.t9BackspaceButton.name + 'SwipeUpHintForegroundStyle']:
      basicStyle.newAlphabeticButtonHintStyle(isDark, { fontSize: 20 }) + { text: '清空' },
    [params.keyboard.t9BackspaceButton.name + 'SwipeDownHintForegroundStyle']:
      basicStyle.newAlphabeticButtonHintStyle(isDark, { fontSize: 20 }) + { text: '撤销' },
  }

  + basicStyle.newSystemButton(
    params.keyboard.alphabeticButton.name,
    isDark,
    {
      size: {
        width: { percentage: 0.2 },
      },
    } + params.keyboard.alphabeticButton.params,
  )

  + basicStyle.newSystemButton(
    params.keyboard.t9RestInputButton.name,
    isDark,
    params.keyboard.t9RestInputButton.params
    + { foregroundStyle: basicStyle.kaomojiForegroundStyleNames(params.keyboard.t9RestInputButton.name) },
  )
  // 颜文字 ^_^ 三层文字（覆盖 newSystemButton 自动生成的同名前景样式）
  + basicStyle.newKaomojiForegroundStyles(
    params.keyboard.t9RestInputButton.name,
    isDark,
    params.keyboard.t9RestInputButton.kaomoji,
    isPortrait
  )
  // 打字中显示「重输」（由 t9RestInputButton 的 preediting 改写块引用）
  + {
    t9ResetInputButtonPreeditForegroundStyle: basicStyle.newTextSystemButtonForegroundStyle(isDark, { text: '重输' }),
  }


  + basicStyle.newSystemButton(
    params.keyboard.enterButton.name,
    isDark,
    params.keyboard.enterButton.params
    // 浅色：有内容且非换行类型时变蓝；深色始终灰色；空框禁用（Schema v2 states）
    + basicStyle.newEnterButtonStateParams(isDark)
  );

local extraParams = {
  insets: params.keyboard.button.backgroundInsets.iPhone.landscape,
};

{
  new(isDark, isPortrait):
    local insets = if isPortrait then params.keyboard.button.backgroundInsets.iPhone.portrait else params.keyboard.button.backgroundInsets.iPhone.landscape;

    local extraParams = {
      insets: insets,
    };

    preedit.new(isDark)
    + toolbar.new(isDark, {}, true, isPortrait)
    // 常态工具栏：分隔线常显，下方一行 8 个图标（键盘菜单、行首、Tab、常用语、剪贴板、换行、行尾、收起键盘）
    + { toolbarLayout: toolbar.toolbarLayout(true) }
    + toolbar.toolbarButtons(isDark)
    + halfVStackStyle.style
    + narrowVStackStyle.style
    + wideVStackStyle.style
    + basicStyle.newKeyboardBackgroundStyle(isDark)
    + basicStyle.newAlphabeticButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newAlphabeticButtonHintStyle(isDark)
    + basicStyle.newSystemButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newBlueButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newBlueButtonForegroundStyle(isDark, params.keyboard.enterButton.params)
    + basicStyle.newAlphabeticHintBackgroundStyle(isDark, { cornerRadius: 10 })
    + newKeyLayout(isDark, isPortrait)
    + t9OneButtonPreeditStyles(isDark)
    + newT9OneButtonSymbolsGrid(isDark)
    + basicStyle.newEnterButtonForegroundStyle(isDark, params.keyboard.enterButton.params)
    + basicStyle.newCommitCandidateForegroundStyle(isDark, { text: '选定' }),

}

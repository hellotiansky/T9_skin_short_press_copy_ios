local params = import '../Constants/Keyboard.libsonnet';
local basicStyle = import 'BasicStyle.libsonnet';
local preedit = import 'Preedit.libsonnet';
local toolbar = import 'Toolbar.libsonnet';
local utils = import 'Utils.libsonnet';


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
                  Cell: params.keyboard.pinyinButton.name,
                },
                {
                  Cell: params.keyboard.numericSymbolsCollection.name,
                },
              ],
            },
          },
          {
            VStack: {
              style: wideVStackStyle.name,
              subviews: [
                {
                  Cell: params.keyboard.oneButton.name,
                },
                {
                  Cell: params.keyboard.fourButton.name,
                },
                {
                  Cell: params.keyboard.sevenButton.name,
                },
                {
                  Cell: params.keyboard.symbolicButton.name,
                },
              ],
            },
          },
          {
            VStack: {
              style: wideVStackStyle.name,
              subviews: [
                {
                  Cell: params.keyboard.twoButton.name,
                },
                {
                  Cell: params.keyboard.fiveButton.name,
                },
                {
                  Cell: params.keyboard.eightButton.name,
                },
                {
                  Cell: params.keyboard.zeroButton.name,
                },
              ],
            },
          },
          {
            VStack: {
              style: wideVStackStyle.name,
              subviews: [
                {
                  Cell: params.keyboard.threeButton.name,
                },
                {
                  Cell: params.keyboard.sixButton.name,
                },
                {
                  Cell: params.keyboard.nineButton.name,
                },
                {
                  Cell: params.keyboard.spaceButton.name,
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
                  Cell: params.keyboard.periodButton.name,
                },
                {
                  Cell: params.keyboard.equalButton.name,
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

    // 中间留白
    {
      VStack: {
      },
    },

    // 右半侧符号键盘
    {
      VStack: {
        style: halfVStackStyle.name,
        subviews: [
          {
            Cell: params.keyboard.numericCategorySymbolCollection.name,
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
    [params.keyboard.numericSymbolsCollection.name]: {

    } + params.keyboard.numericSymbolsCollection.params,
  }

  + {
    // 集合视图定义
    [params.keyboard.numericCategorySymbolCollection.name]: {

    } + params.keyboard.numericCategorySymbolCollection.params,
  }

  + basicStyle.newAlphabeticButton(
    params.keyboard.oneButton.name,
    isDark,
    params.keyboard.oneButton.params,
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.twoButton.name,
    isDark,
    params.keyboard.twoButton.params,
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.threeButton.name,
    isDark,
    params.keyboard.threeButton.params,
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.fourButton.name,
    isDark,
    params.keyboard.fourButton.params,
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.fiveButton.name,
    isDark,
    params.keyboard.fiveButton.params,
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.sixButton.name,
    isDark,
    params.keyboard.sixButton.params,
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.sevenButton.name,
    isDark,
    params.keyboard.sevenButton.params,
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.eightButton.name,
    isDark,
    params.keyboard.eightButton.params,
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.nineButton.name,
    isDark,
    params.keyboard.nineButton.params,
    needHint=false
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.zeroButton.name,
    isDark,
    params.keyboard.zeroButton.params,
    needHint=false
  )

  + basicStyle.newSystemButton(
    params.keyboard.symbolicButton.name,
    isDark,
    {
      size: { height: '1/4' },
    } + params.keyboard.symbolicButton.params
  )

  + basicStyle.newSystemButton(
    params.keyboard.pinyinButton.name,
    isDark,
    {
      size: { height: '1/4' },
    } + params.keyboard.pinyinButton.params
  )

  + basicStyle.newSystemButton(
    params.keyboard.returnLastKeyboardButton.name,
    isDark,
    params.keyboard.returnLastKeyboardButton.params
  )

  + basicStyle.newSystemButton(
    params.keyboard.spaceButton.name,
    isDark,
    params.keyboard.spaceButton.params
  )

  // 删除键：上滑清空、下滑撤销（与九键、26 键删除键一致）。键面只保留删除图标，不显示角标，
  // 滑动时弹气泡提示，点按不弹气泡。
  + basicStyle.newSystemButton(
    params.keyboard.t9BackspaceButton.name,
    isDark,
    params.keyboard.t9BackspaceButton.params,
  )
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
    params.keyboard.periodButton.name,
    isDark,
    params.keyboard.periodButton.params,
  )

  + basicStyle.newSystemButton(
    params.keyboard.equalButton.name,
    isDark,
    params.keyboard.equalButton.params,
  )

  + basicStyle.newSystemButton(
    params.keyboard.enterButton.name,
    isDark,
    params.keyboard.enterButton.params
    // 与九键 / 26 键共用同一套回车规则（Schema v2 states）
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
    // 与 T9 拼音键盘使用同一套工具栏（音节栏 + 候选词栏，高度一致），
    // 从 T9 按「123」切到数字键盘时整体高度不变、按键位置不变，没有落差感。
    + toolbar.new(isDark, {}, true, isPortrait)
    // 常态工具栏：与九键、26 键相同的 8 个图标（不显示分隔线），三种键盘切换时顶部一致；
    // 不带按下气泡（元书在数字键盘上显示工具栏气泡时整块键盘区会变空白）
    + { toolbarLayout: toolbar.toolbarLayout(false) }
    + toolbar.toolbarButtons(isDark, false)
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
    + basicStyle.newEnterButtonForegroundStyle(isDark, params.keyboard.enterButton.params)
    + basicStyle.newCommitCandidateForegroundStyle(isDark, { text: '选定' }),

}

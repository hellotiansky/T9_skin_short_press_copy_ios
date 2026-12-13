local fonts = import '../Constants/Fonts.libsonnet';
local params = import '../Constants/Keyboard.libsonnet';
local basicStyle = import 'BasicStyle.libsonnet';
local preedit = import 'Preedit.libsonnet';
local toolbar = import 'Toolbar.libsonnet';
local utils = import 'Utils.libsonnet';

local hintStyle = {
  hintStyle: {
    size: { width: 50, height: 50 },
  },
};

local topBadgeLabelUpParams = {
  center: {
    y: 0.2,
  },
  fontSize: fonts.iPhone.button.doubleLabelSmallFontSize,
};

local leftBadgeLabelUpParams = {
  center: {
    x: 0.25,
    y: 0.2,
  },
  fontSize: fonts.iPhone.button.doubleLabelSmallFontSize,
};

local rightBadgeLabelUpParams = {
  center: {
    x: 0.75,
    y: 0.2,
  },
  fontSize: fonts.iPhone.button.doubleLabelSmallFontSize,
};

local createSwipeUpHintStyle(isDark, params={}) = {
  [params.name + 'SwipeUpHintForegroundStyle']:
    basicStyle.newAlphabeticButtonHintStyle(isDark) + basicStyle.getKeyboardActionText(params.params),
};

local createSwipeDownHintStyle(isDark, params={}) = {
  [params.name + 'SwipeDownHintForegroundStyle']:
    basicStyle.newAlphabeticButtonHintStyle(isDark) + basicStyle.getKeyboardActionText(params.params),
};

local createButtonForegroundStyle(isDark, params={}) = {
  [params.name + 'ForegroundStyle']:
    basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.params),
};

local createTopBadgeForegroundStyle(isDark, params={}) = {
  [params.name + 'BadgeForegroundStyle']:
    basicStyle.newAlphabeticButtonSwipeForegroundStyle(isDark, params.params + topBadgeLabelUpParams),
};

local createLeftTopBadgeForegroundStyle(isDark, params={}) = {
  [params.name + 'BadgeForegroundStyle']:
    basicStyle.newAlphabeticButtonSwipeForegroundStyle(isDark, params.params + leftBadgeLabelUpParams),
};

local createRightTopBadgeForegroundStyle(isDark, params={}) = {
  [params.name + 'BadgeForegroundStyle']:
    basicStyle.newAlphabeticButtonSwipeForegroundStyle(isDark, params.params + rightBadgeLabelUpParams),
};

// ---- 上滑角标 / 下滑提示（移植自 T9_i2Nine 的 26 键）----
// 角标文字直接取自按键定义里的 swipeUpAction / swipeDownAction；
// 快捷指令（剪切、复制…）没有可显示的字符，用 swipeUpText / swipeDownText 指定文字，
// 也可用 swipeDownSystemImageName 显示 SF Symbols 图标。
local bottomBadgeLabelDownParams = {
  center: {
    y: 0.8,
  },
  fontSize: fonts.iPhone.button.doubleLabelSmallFontSize,
};

// 动作对应的可输入字符；快捷指令、tab 等返回空串
local swipeActionText(action) =
  if std.type(action) == 'object' && std.objectHas(action, 'symbol') then action.symbol
  else if std.type(action) == 'object' && std.objectHas(action, 'character') then action.character
  else '';

local swipeLabelText(p, actionKey, textKey) =
  if std.objectHas(p, textKey) then p[textKey]
  else if std.objectHas(p, actionKey) then swipeActionText(p[actionKey])
  else '';

local newSwipeLetterButton(isDark, button, extraParams={}) =
  local p = button.params;
  local name = button.name;
  local upText = swipeLabelText(p, 'swipeUpAction', 'swipeUpText');
  local downText = swipeLabelText(p, 'swipeDownAction', 'swipeDownText');
  local downImage = if std.objectHas(p, 'swipeDownSystemImageName') then p.swipeDownSystemImageName else '';
  // 上 / 下滑气泡只给能输入字符的动作，快捷指令不弹气泡
  local upHint = if std.objectHas(p, 'swipeUpAction') then swipeActionText(p.swipeUpAction) else '';
  local downHint = if std.objectHas(p, 'swipeDownAction') then swipeActionText(p.swipeDownAction) else '';
  local upBadgeName = name + 'SwipeUpBadgeForegroundStyle';
  local downBadgeName = name + 'SwipeDownBadgeForegroundStyle';
  local upHintName = name + 'SwipeUpHintForegroundStyle';
  local downHintName = name + 'SwipeDownHintForegroundStyle';
  basicStyle.newAlphabeticButton(
    name,
    isDark,
    extraParams
    + p {
      hintStyle: hintStyle.hintStyle
                 + (if upHint != '' then { swipeUpForegroundStyle: upHintName } else {})
                 + (if downHint != '' then { swipeDownForegroundStyle: downHintName } else {}),
    }
    + {
      foregroundStyleName:
        [name + 'ForegroundStyle']
        + (if upText != '' then [upBadgeName] else [])
        + (if downText != '' || downImage != '' then [downBadgeName] else []),
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, button)
        + (
          if upText != '' then
            { [upBadgeName]: basicStyle.newAlphabeticButtonSwipeForegroundStyle(isDark, { text: upText } + topBadgeLabelUpParams) }
          else {}
        )
        + (
          if downImage != '' then
            { [downBadgeName]: basicStyle.newAlphabeticButtonSwipeForegroundStyle(isDark, { systemImageName: downImage } + bottomBadgeLabelDownParams) }
          else if downText != '' then
            { [downBadgeName]: basicStyle.newAlphabeticButtonSwipeForegroundStyle(isDark, { text: downText } + bottomBadgeLabelDownParams) }
          else {}
        ),
    }
  )
  + (if upHint != '' then { [upHintName]: basicStyle.newAlphabeticButtonHintStyle(isDark) + { text: upHint } } else {})
  + (if downHint != '' then { [downHintName]: basicStyle.newAlphabeticButtonHintStyle(isDark) + { text: downHint } } else {});

// 回车键：Schema v2 直接用 hasText / returnKeyEnabled 判断输入框内容，
// 不再需要 v1 的 52 条字母监听通知 + 锁定蓝色（规则见 BasicStyle.newEnterButtonStateParams）。

// matchT9Height：26 键顶部使用与 T9 相同的预编辑区 + 音节栏 + 候选栏，总高度与 T9 一致，
//                来回切换时键盘不需要改变高度。
// 实测：高度一致后 26 键 ↔ T9 来回切换不再卡顿（卡顿来自切换时键盘高度变化），选用 true。
local matchT9Height = true;

// 标准26键布局
local alphabeticKeyboardLayout(addSemicolon=false) = {
  keyboardLayout: [
    {
      HStack: {
        subviews: [
          {
            Cell: params.keyboard.qButton.name,
          },
          {
            Cell: params.keyboard.wButton.name,
          },
          {
            Cell: params.keyboard.eButton.name,
          },
          {
            Cell: params.keyboard.rButton.name,
          },
          {
            Cell: params.keyboard.tButton.name,
          },
          {
            Cell: params.keyboard.yButton.name,
          },
          {
            Cell: params.keyboard.uButton.name,
          },
          {
            Cell: params.keyboard.iButton.name,
          },
          {
            Cell: params.keyboard.oButton.name,
          },
          {
            Cell: params.keyboard.pButton.name,
          },
        ],
      },
    },
    {
      HStack: {
        subviews: [
          {
            Cell: params.keyboard.aButton.name,
          },
          {
            Cell: params.keyboard.sButton.name,
          },
          {
            Cell: params.keyboard.dButton.name,
          },
          {
            Cell: params.keyboard.fButton.name,
          },
          {
            Cell: params.keyboard.gButton.name,
          },
          {
            Cell: params.keyboard.hButton.name,
          },
          {
            Cell: params.keyboard.jButton.name,
          },
          {
            Cell: params.keyboard.kButton.name,
          },
          {
            Cell: params.keyboard.lButton.name,
          },
          (
            if addSemicolon == true then
              {
                Cell: params.keyboard.semicolonButton.name,
              }
            else {}
          ),
        ],
      },
    },
    {
      HStack: {
        subviews: [
          {
            Cell: params.keyboard.shiftButton.name,
          },
          {
            Cell: params.keyboard.zButton.name,
          },
          {
            Cell: params.keyboard.xButton.name,
          },
          {
            Cell: params.keyboard.cButton.name,
          },
          {
            Cell: params.keyboard.vButton.name,
          },
          {
            Cell: params.keyboard.bButton.name,
          },
          {
            Cell: params.keyboard.nButton.name,
          },
          {
            Cell: params.keyboard.mButton.name,
          },
          {
            Cell: params.keyboard.backspaceButton.name,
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
            Cell: params.keyboard.commaButton.name,
          },
          {
            Cell: params.keyboard.spaceButton.name,
          },
          {
            Cell: params.keyboard.t9PinyinButton.name,
          },
          {
            Cell: params.keyboard.enterButton.name,
          },
        ],
      },
    },
  ],
};


local newKeyLayout(isDark=false, isPortrait=true, addSemicolon=true) =
  local keyboardHeight = if isPortrait then params.keyboard.height.iPhone.portrait else params.keyboard.height.iPhone.landscape;
  {
    keyboardHeight: keyboardHeight,
    keyboardStyle: utils.newBackgroundStyle(style=basicStyle.keyboardBackgroundStyleName),
  }
  + alphabeticKeyboardLayout(addSemicolon)

  // First Row
  + newSwipeLetterButton(isDark, params.keyboard.qButton)

  + basicStyle.newAlphabeticButton(
    params.keyboard.wButton.name,
    isDark,
    params.keyboard.wButton.params {
      hintStyle: hintStyle.hintStyle {
        swipeUpForegroundStyle: params.keyboard.twoButton.name + 'SwipeUpHintForegroundStyle',
      },
    }
    + {
      foregroundStyleName: [
        params.keyboard.wButton.name + 'ForegroundStyle',
        params.keyboard.twoButton.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.wButton)
        + createTopBadgeForegroundStyle(isDark, params.keyboard.twoButton),
    }
  ) + createSwipeUpHintStyle(isDark, params.keyboard.twoButton)

  + basicStyle.newAlphabeticButton(
    params.keyboard.eButton.name,
    isDark,
    params.keyboard.eButton.params {
      hintStyle: hintStyle.hintStyle {
        swipeUpForegroundStyle: params.keyboard.threeButton.name + 'SwipeUpHintForegroundStyle',
      },
    }
    + {
      foregroundStyleName: [
        params.keyboard.eButton.name + 'ForegroundStyle',
        params.keyboard.threeButton.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.eButton)
        + createTopBadgeForegroundStyle(isDark, params.keyboard.threeButton),
    }
  ) + createSwipeUpHintStyle(isDark, params.keyboard.threeButton)

  + basicStyle.newAlphabeticButton(
    params.keyboard.rButton.name,
    isDark,
    params.keyboard.rButton.params {
      hintStyle: hintStyle.hintStyle {
        swipeUpForegroundStyle: params.keyboard.fourButton.name + 'SwipeUpHintForegroundStyle',
      },
    }
    + {
      foregroundStyleName: [
        params.keyboard.rButton.name + 'ForegroundStyle',
        params.keyboard.fourButton.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.rButton)
        + createTopBadgeForegroundStyle(isDark, params.keyboard.fourButton),
    }
  ) + createSwipeUpHintStyle(isDark, params.keyboard.fourButton)

  + basicStyle.newAlphabeticButton(
    params.keyboard.tButton.name,
    isDark,
    params.keyboard.tButton.params {
      hintStyle: hintStyle.hintStyle {
        swipeUpForegroundStyle: params.keyboard.fiveButton.name + 'SwipeUpHintForegroundStyle',
      },
    }
    + {
      foregroundStyleName: [
        params.keyboard.tButton.name + 'ForegroundStyle',
        params.keyboard.fiveButton.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.tButton)
        + createTopBadgeForegroundStyle(isDark, params.keyboard.fiveButton),
    }
  ) + createSwipeUpHintStyle(isDark, params.keyboard.fiveButton)

  + basicStyle.newAlphabeticButton(
    params.keyboard.yButton.name,
    isDark,
    params.keyboard.yButton.params {
      hintStyle: hintStyle.hintStyle {
        swipeUpForegroundStyle: params.keyboard.sixButton.name + 'SwipeUpHintForegroundStyle',
      },
    }
    + {
      foregroundStyleName: [
        params.keyboard.yButton.name + 'ForegroundStyle',
        params.keyboard.sixButton.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.yButton)
        + createTopBadgeForegroundStyle(isDark, params.keyboard.sixButton),
    }
  ) + createSwipeUpHintStyle(isDark, params.keyboard.sixButton)

  + basicStyle.newAlphabeticButton(
    params.keyboard.uButton.name,
    isDark,
    params.keyboard.uButton.params {
      hintStyle: hintStyle.hintStyle {
        swipeUpForegroundStyle: params.keyboard.sevenButton.name + 'SwipeUpHintForegroundStyle',
      },
    }
    + {
      foregroundStyleName: [
        params.keyboard.uButton.name + 'ForegroundStyle',
        params.keyboard.sevenButton.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.uButton)
        + createTopBadgeForegroundStyle(isDark, params.keyboard.sevenButton),
    }
  ) + createSwipeUpHintStyle(isDark, params.keyboard.sevenButton)

  + basicStyle.newAlphabeticButton(
    params.keyboard.iButton.name,
    isDark,
    params.keyboard.iButton.params {
      hintStyle: hintStyle.hintStyle {
        swipeUpForegroundStyle: params.keyboard.eightButton.name + 'SwipeUpHintForegroundStyle',
      },
    }
    + {
      foregroundStyleName: [
        params.keyboard.iButton.name + 'ForegroundStyle',
        params.keyboard.eightButton.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.iButton)
        + createTopBadgeForegroundStyle(isDark, params.keyboard.eightButton),
    }
  ) + createSwipeUpHintStyle(isDark, params.keyboard.eightButton)

  + newSwipeLetterButton(isDark, params.keyboard.oButton)

  + newSwipeLetterButton(isDark, params.keyboard.pButton)

  // Second Row
  + newSwipeLetterButton(
    isDark,
    params.keyboard.aButton,
    (
      if addSemicolon == false then
        {
          size:
            { width: '168.75/1125' },
          bounds:
            { width: '111/168.75', alignment: 'right' },
        }
      else {}
    )
  )

  + newSwipeLetterButton(isDark, params.keyboard.sButton)

  + newSwipeLetterButton(isDark, params.keyboard.dButton)

  + newSwipeLetterButton(isDark, params.keyboard.fButton)

  + newSwipeLetterButton(isDark, params.keyboard.gButton)

  + newSwipeLetterButton(isDark, params.keyboard.hButton)

  + newSwipeLetterButton(isDark, params.keyboard.jButton)

  + newSwipeLetterButton(isDark, params.keyboard.kButton)

  + newSwipeLetterButton(
    isDark,
    params.keyboard.lButton,
    (
      if addSemicolon == false then
        {
          size:
            { width: '168.75/1125' },
          bounds:
            { width: '111/168.75', alignment: 'left' },
        }
      else {}
    )
  )

  + (
    if addSemicolon == true then
      basicStyle.newAlphabeticButton(
        params.keyboard.semicolonButton.name,
        isDark,
        params.keyboard.semicolonButton.params {
          hintStyle: hintStyle.hintStyle {
            swipeUpForegroundStyle: params.keyboard.colonButton.name + 'SwipeUpHintForegroundStyle',
          },
        }
        + {
          foregroundStyleName: [
            params.keyboard.semicolonButton.name + 'ForegroundStyle',
            params.keyboard.colonButton.name + 'BadgeForegroundStyle',
          ],
        }
        + {
          foregroundStyle:
            createButtonForegroundStyle(isDark, params.keyboard.semicolonButton)
            + createTopBadgeForegroundStyle(isDark, params.keyboard.colonButton),
        }
      ) + createSwipeUpHintStyle(isDark, params.keyboard.colonButton)
    else {}
  )


  // Third Row

  + basicStyle.newSystemButton(
    params.keyboard.shiftButton.name,
    isDark,
    {
      size:
        { width: { percentage: 0.15 } },
      bounds:
        { width: '151/168.75', alignment: 'left' },
    }
    + params.keyboard.shiftButton.params
    + {
      uppercasedStateForegroundStyle: params.keyboard.shiftButton.name + 'UppercasedForegroundStyle',
    }
    + {
      capsLockedStateForegroundStyle: params.keyboard.shiftButton.name + 'CapsLockedForegroundStyle',
    }
  )
  + {
    [params.keyboard.shiftButton.name + 'UppercasedForegroundStyle']:
      basicStyle.newImageSystemButtonForegroundStyle(isDark, params.keyboard.shiftButton.uppercasedParams),
    [params.keyboard.shiftButton.name + 'CapsLockedForegroundStyle']:
      basicStyle.newImageSystemButtonForegroundStyle(isDark, params.keyboard.shiftButton.capsLockedParams),
  }

  + newSwipeLetterButton(isDark, params.keyboard.zButton)

  + newSwipeLetterButton(isDark, params.keyboard.xButton)


  + newSwipeLetterButton(isDark, params.keyboard.cButton)

  + newSwipeLetterButton(isDark, params.keyboard.vButton)

  + newSwipeLetterButton(isDark, params.keyboard.bButton)

  + newSwipeLetterButton(isDark, params.keyboard.nButton)

  + newSwipeLetterButton(isDark, params.keyboard.mButton)

  // 26 键删除键：上滑清空、下滑撤销（与九键删除键功能一致），
  // 键面只保留删除图标，不显示「清空」「撤销」角标（滑动时弹气泡提示）；九键、数字键盘的删除键也是同样的操作。
  + basicStyle.newSystemButton(
    params.keyboard.backspaceButton.name,
    isDark,
    {
      size:
        { width: { percentage: 0.15 } },
      bounds:
        { width: '151/168.75', alignment: 'right' },
    } + params.keyboard.backspaceButton.params + {
      swipeUpAction: { shortcut: '#deleteText' },
      swipeDownAction: { shortcut: '#undo' },
    },
  )
  // 删除键气泡：上滑弹「清空」、下滑弹「撤销」，点按不弹气泡。
  // 气泡底色不放在 hintStyle.backgroundStyle（点按时也会画出来，成为空白气泡），
  // 而是作为滑动前景数组的第一层（alphabeticHintBackgroundStyle + 文字），只在滑动时出现；
  // hintStyle 本身不设 backgroundStyle / foregroundStyle，点按时什么都不画。
  + {
    [params.keyboard.backspaceButton.name]+: {
      hintStyle: params.keyboard.backspaceButton.name + 'HintStyle',
    },
    [params.keyboard.backspaceButton.name + 'HintStyle']: {
      size: { width: 60, height: 50 },
      swipeUpForegroundStyle: [
        basicStyle.alphabeticHintBackgroundStyleName,
        params.keyboard.backspaceButton.name + 'SwipeUpHintForegroundStyle',
      ],
      swipeDownForegroundStyle: [
        basicStyle.alphabeticHintBackgroundStyleName,
        params.keyboard.backspaceButton.name + 'SwipeDownHintForegroundStyle',
      ],
    },
    [params.keyboard.backspaceButton.name + 'SwipeUpHintForegroundStyle']:
      basicStyle.newAlphabeticButtonHintStyle(isDark, { fontSize: 20 }) + { text: '清空' },
    [params.keyboard.backspaceButton.name + 'SwipeDownHintForegroundStyle']:
      basicStyle.newAlphabeticButtonHintStyle(isDark, { fontSize: 20 }) + { text: '撤销' },
  }

  // Fourth Row

  // 原 123 键改为 En/中：切换回 T9 拼音键盘（不再切数字键盘）
  + basicStyle.newSystemButton(
    params.keyboard.numericButton.name,
    isDark,
    {
      size:
        { width: { percentage: 0.2 } },
    }
    + params.keyboard.numericButton.params {
      action: { keyboardType: 'pinyin' },
      text: '拼音',
    }
  )


  // 原逗号键改为 #+=：切换到符号键盘
  + basicStyle.newAlphabeticButton(
    params.keyboard.commaButton.name,
    isDark,
    {
      size:
        { width: { percentage: 0.1 } },
    }
    + {
      action: { keyboardType: 'symbolic' },
      text: '#@¥',
      fontSize: 16,
    },
    needHint=false,
  )

  + basicStyle.newAlphabeticButton(
    params.keyboard.spaceButton.name,
    isDark,
    params.keyboard.spaceButton.params,
    needHint=false
  )

  // 原 En/中 键改为输入英文点号；不设上滑 / 下滑
  + newSwipeLetterButton(
    isDark,
    {
      name: params.keyboard.t9PinyinButton.name,
      params: {
        action: { symbol: '.' },
        text: '.',
      },
    },
    {
      size:
        { width: { percentage: 0.1 } },
    }
  )

  + basicStyle.newSystemButton(
    params.keyboard.enterButton.name,
    isDark,
    {
      size:
        { width: { percentage: 0.2 } },
    }
    + params.keyboard.enterButton.params
    // 浅色：有内容且非换行类型时变蓝；深色始终灰色；空框禁用（Schema v2 states）
    + basicStyle.newEnterButtonStateParams(isDark)
  )
;

{
  // 生成 YAML 文本（供 main.jsonnet 使用）
  manifest(content): std.toString(content),

  new(isDark, isPortrait, addSemicolon=false):
    local insets = if isPortrait then params.keyboard.button.backgroundInsets.iPhone.portrait else params.keyboard.button.backgroundInsets.iPhone.landscape;

    local extraParams = {
      insets: insets,
    };

    preedit.new(isDark)
    // 26 键顶部的空白区域（预编辑区+候选词栏）用来放 10 个功能图标按钮；
    // 顶部音节占位行左右两端另外放「元书设置」「收起键盘」（showSettingsButton 开关，复用 T9 同款按钮定义）。
    // 替换原来挂在字母键下滑手势上的行首/行尾/Tab/撤销/剪切/复制/粘贴/全选/清空/换行，
    // useFunctionIconBar 复用 matchT9Height 撑起来的高度，不额外占用空间。
    + toolbar.new(isDark, {}, matchT9Height, isPortrait, useFunctionIconBar=true, showSettingsButton=true)
    + basicStyle.newKeyboardBackgroundStyle(isDark)
    + basicStyle.newAlphabeticButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newAlphabeticButtonHintStyle(isDark)
    + basicStyle.newSystemButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newBlueButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newBlueButtonForegroundStyle(isDark, params.keyboard.enterButton.params)
    + basicStyle.newAlphabeticHintBackgroundStyle(isDark, { cornerRadius: 10 })
    + newKeyLayout(isDark, isPortrait, addSemicolon)
    + basicStyle.newEnterButtonForegroundStyle(isDark, params.keyboard.enterButton.params)
    + basicStyle.newCommitCandidateForegroundStyle(isDark, { text: '选定' })
    // 26 键去掉顶部预编辑区，但保留 40pt 的横向候选词栏（工具栏）：
    // 在 T9 打字中（有未上屏拼音）直接按 ABC 切过来时，候选词显示在候选栏里，
    // 不会再叠到 QWERTY 按键上。
    + (if matchT9Height then {} else { preeditHeight: 0 }),
}

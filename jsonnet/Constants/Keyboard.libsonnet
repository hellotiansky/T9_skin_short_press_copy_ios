local colors = import 'Colors.libsonnet';
local fonts = import 'Fonts.libsonnet';

{
  local root = self,

  preedit: {
    height: 25,
    insets: {
      top: 2,
      left: 4,
    },
    fontSize: fonts.preeditFontSize,
  },

  toolbar: {
    height: 40,
  },

  candidateStyle: {
    highlightBackgroundColor: colors.candidateHighlightColor,
    preferredBackgroundColor: colors.candidateHighlightColor,
    preferredIndexColor: colors.candidateForegroundColor,
    preferredTextColor: colors.candidateForegroundColor,
    preferredCommentColor: colors.candidateForegroundColor,
    indexColor: colors.candidateForegroundColor,
    textColor: colors.candidateForegroundColor,
    commentColor: colors.candidateForegroundColor,
    indexFontSize: fonts.candidateIndexFontSize,
    //indexFontWeight: 'ultraLight',
    textFontSize: fonts.candidateTextFontSize,
    //textFontWeight: 'regular',
    commentFontSize: fonts.candidateCommentFontSize,
    //commentFontWeight: 'black',
  },

  horizontalCandidateStyle:
    {
      insets: {
        top: 8,
        left: 3,
        bottom: 1,
      },
      expandButton: {
        systemImageName: 'chevron.down',  // 与原生九键一致：展开用向下箭头
        normalColor: colors.toolbarButtonForegroundColor,
        highlightColor: colors.toolbarButtonHighlightedForegroundColor,
        fontSize: 17,  // 与纵向候选的收回键同大
      },
    },

  verticalCandidateStyle:
    {
      // 纵向候选展开态：候选词列表占左侧大部分宽度，右侧是一列竖排的 4 个功能键
      // （从上到下：返回 / 退格 / 下一页 / 上一页）。
      //  - toolColumnWidth：右侧按钮列固定宽度，不随设备宽度变化；
      //  - toolButtonInsets：每个按钮四周的留白，相邻按键之间的间隙就是靠这个留白撑出来的，
      //    不需要像之前水平排列时那样额外加间隔格；
      //  - toolButtonCornerRadius：按钮圆角。
      candidateCollectionStyle: {
        insets: { top: 8, bottom: 8, left: 8, right: 8 },
        backgroundColor: colors.keyboardBackgroundColor,
        maxRows: 5,
        maxColumns: 6,
        separatorColor: colors.candidateSeparatorColor,
      },
      toolColumnWidth: 58,
      toolButtonInsets: { top: 6, bottom: 6, left: 6, right: 8 },
      toolButtonCornerRadius: 11,
      pageUpButton: {
        action: { shortcut: '#verticalCandidatesPageUp' },
        systemImageName: 'chevron.up',
        normalColor: colors.toolbarButtonForegroundColor,
        highlightColor: colors.toolbarButtonHighlightedForegroundColor,
        fontSize: 15,
      },
      pageDownButton: {
        action: { shortcut: '#verticalCandidatesPageDown' },
        systemImageName: 'chevron.down',
        normalColor: colors.toolbarButtonForegroundColor,
        highlightColor: colors.toolbarButtonHighlightedForegroundColor,
        fontSize: 15,
      },
      returnButton: {
        action: { shortcut: '#candidatesBarStateToggle' },
        // 倒退箭头：语义上对应“退回横向候选栏”，呼应展开按钮的 chevron.forward
        systemImageName: 'chevron.up',  // 与原生九键一致：收回用向上箭头
        normalColor: colors.toolbarButtonForegroundColor,
        highlightColor: colors.toolbarButtonHighlightedForegroundColor,
        fontSize: 15,
      },
    },

  keyboard: {
    height: {
      iPhone: {
        portrait: 216,  // 54 * 4
        landscape: 160,  // 40 * 4
      },
      iPad: {
        portrait: 311,  // 64 * 4 + 55
        landscape: 414,  // 86 * 4 + 70
      },
    },

    button: {
      backgroundInsets: {
        iPhone: {
          portrait: { top: 3, left: 3, bottom: 3, right: 3 },
          landscape: { top: 3, left: 3, bottom: 3, right: 3 },
        },
        ipad: {
          portrait: { top: 3, left: 3, bottom: 3, right: 3 },
          landscape: { top: 4, left: 6, bottom: 4, right: 6 },
        },
      },
    },

    // 按键定义
    // 26 键上下滑（移植自 T9_i2Nine）：键面上方 / 下方的角标直接取自 swipeUpAction / swipeDownAction，
    // 快捷指令用 swipeUpText / swipeDownText 指定角标文字（也可用 swipeDownSystemImageName 显示图标）。
    qButton: {
      name: 'qButton',
      params: {
        action: { symbol: 'q' },
        uppercasedStateAction: { symbol: 'Q' },
        swipeUpAction: { symbol: '1' },
      },
    },
    wButton: {
      name: 'wButton',
      params: {
        action: { symbol: 'w' },
        uppercasedStateAction: { symbol: 'W' },
        swipeUpAction: { symbol: '2' },
      },
    },
    eButton: {
      name: 'eButton',
      params: {
        action: { symbol: 'e' },
        uppercasedStateAction: { symbol: 'E' },
        swipeUpAction: { symbol: '3' },
      },
    },
    rButton: {
      name: 'rButton',
      params: {
        action: { symbol: 'r' },
        uppercasedStateAction: { symbol: 'R' },
        swipeUpAction: { symbol: '4' },
      },
    },
    tButton: {
      name: 'tButton',
      params: {
        action: { symbol: 't' },
        uppercasedStateAction: { symbol: 'T' },
        swipeUpAction: { symbol: '5' },
      },
    },
    yButton: {
      name: 'yButton',
      params: {
        action: { symbol: 'y' },
        uppercasedStateAction: { symbol: 'Y' },
        swipeUpAction: { symbol: '6' },
      },
    },
    uButton: {
      name: 'uButton',
      params: {
        action: { symbol: 'u' },
        uppercasedStateAction: { symbol: 'U' },
        swipeUpAction: { symbol: '7' },
      },
    },
    iButton: {
      name: 'iButton',
      params: {
        action: { symbol: 'i' },
        uppercasedStateAction: { symbol: 'I' },
        swipeUpAction: { symbol: '8' },
      },
    },
    oButton: {
      name: 'oButton',
      params: {
        action: { symbol: 'o' },
        uppercasedStateAction: { symbol: 'O' },
        swipeUpAction: { symbol: '9' },
      },
    },
    pButton: {
      name: 'pButton',
      params: {
        action: { symbol: 'p' },
        uppercasedStateAction: { symbol: 'P' },
        swipeUpAction: { symbol: '0' },
      },
    },

    // 第二行字母键 (ASDF)
    aButton: {
      name: 'aButton',
      params: {
        action: { symbol: 'a' },
        uppercasedStateAction: { symbol: 'A' },
        swipeUpAction: { symbol: '#' },
      },
    },
    sButton: {
      name: 'sButton',
      params: {
        action: { symbol: 's' },
        uppercasedStateAction: { symbol: 'S' },
        swipeUpAction: { symbol: '@' },
      },
    },
    dButton: {
      name: 'dButton',
      params: {
        action: { symbol: 'd' },
        uppercasedStateAction: { symbol: 'D' },
        swipeUpAction: { symbol: ':' },
      },
    },
    fButton: {
      name: 'fButton',
      params: {
        action: { symbol: 'f' },
        uppercasedStateAction: { symbol: 'F' },
        swipeUpAction: { symbol: '-' },
      },
    },
    gButton: {
      name: 'gButton',
      params: {
        action: { symbol: 'g' },
        uppercasedStateAction: { symbol: 'G' },
        swipeUpAction: { symbol: '_' },
      },
    },
    hButton: {
      name: 'hButton',
      params: {
        action: { symbol: 'h' },
        uppercasedStateAction: { symbol: 'H' },
        swipeUpAction: { symbol: "'" },
      },
    },
    jButton: {
      name: 'jButton',
      params: {
        action: { symbol: 'j' },
        uppercasedStateAction: { symbol: 'J' },
        swipeUpAction: { symbol: ',' },
      },
    },
    kButton: {
      name: 'kButton',
      params: {
        action: { symbol: 'k' },
        uppercasedStateAction: { symbol: 'K' },
        swipeUpAction: { symbol: '/' },
      },
    },

    lButton: {
      name: 'lButton',
      params: {
        action: { symbol: 'l' },
        uppercasedStateAction: { symbol: 'L' },
        swipeUpAction: { symbol: '\\' },
      },
    },

    // 第三行字母键 (ZXCV)
    zButton: {
      name: 'zButton',
      params: {
        action: { symbol: 'z' },
        uppercasedStateAction: { symbol: 'Z' },
        swipeUpAction: { symbol: '*' },
      },
    },
    xButton: {
      name: 'xButton',
      params: {
        action: { symbol: 'x' },
        uppercasedStateAction: { symbol: 'X' },
        swipeUpAction: { symbol: '&' },
      },
    },
    cButton: {
      name: 'cButton',
      params: {
        action: { symbol: 'c' },
        uppercasedStateAction: { symbol: 'C' },
        swipeUpAction: { symbol: '(' },
      },
    },
    vButton: {
      name: 'vButton',
      params: {
        action: { symbol: 'v' },
        uppercasedStateAction: { symbol: 'V' },
        swipeUpAction: { symbol: ')' },
      },
    },
    bButton: {
      name: 'bButton',
      params: {
        action: { symbol: 'b' },
        uppercasedStateAction: { symbol: 'B' },
        swipeUpAction: { symbol: '[' },
      },
    },
    nButton: {
      name: 'nButton',
      params: {
        action: { symbol: 'n' },
        uppercasedStateAction: { symbol: 'N' },
        swipeUpAction: { symbol: ']' },
      },
    },
    mButton: {
      name: 'mButton',
      params: {
        action: { symbol: 'm' },
        uppercasedStateAction: { symbol: 'M' },
        swipeUpAction: { symbol: ';' },
      },
    },

    // 数字键
    oneButton: {
      name: 'oneButton',
      params: {
        action: { symbol: '1' },
      },
    },
    twoButton: {
      name: 'twoButton',
      params: {
        action: { symbol: '2' },
      },
    },
    threeButton: {
      name: 'threeButton',
      params: {
        action: { symbol: '3' },
      },
    },
    fourButton: {
      name: 'fourButton',
      params: {
        action: { symbol: '4' },
      },
    },
    fiveButton: {
      name: 'fiveButton',
      params: {
        action: { symbol: '5' },
      },
    },
    sixButton: {
      name: 'sixButton',
      params: {
        action: { symbol: '6' },
      },
    },
    sevenButton: {
      name: 'sevenButton',
      params: {
        action: { symbol: '7' },
      },
    },
    eightButton: {
      name: 'eightButton',
      params: {
        action: { symbol: '8' },
      },
    },
    nineButton: {
      name: 'nineButton',
      params: {
        action: { symbol: '9' },
      },
    },
    zeroButton: {
      name: 'zeroButton',
      params: {
        action: { symbol: '0' },
      },
    },

    // T9 按键
    t9OneButton: {
      name: 't9OneButton',
      params: {
        // 常态：点击输入中文逗号，下滑输入中文问号，上滑输入数字 1
        action: { symbol: '，' },
        swipeDownAction: { symbol: '？' },
        swipeUpAction: { symbol: '1' },
        // 键面中间显示 ，，下方提示下滑的 ？（与 2–9 键上下对称）
        text: '，',
        // 全角逗号字形贴在字框左下角，居中后视觉偏低，上移一点
        center: { x: 0.5, y: 0.4 },
        swipeDownText: '？',
        fontSize: fonts.t9ButtonTextFontSize,
        // 打字（有预编辑）时切换为“分隔”：发送 1 交给九键方案分词；打字态不保留上滑 / 下滑（~ 表示去掉）
        preediting: {
          action: { character: '1' },
          foregroundStyle: 't9OneButtonPreeditForegroundStyle',
          swipeUpAction: null,
          swipeDownAction: null,
        },
      },
    },
    t9TwoButton: {
      name: 't9TwoButton',
      params: {
        action: { character: '2' },
        swipeUpAction: { symbol: '2' },
        // 下滑：Tab（键面下方显示文字 Tab，与 26 键 o 键一致）
        swipeDownAction: 'tab',
        swipeDownText: 'Tab',
        text: 'A\u2009B\u2009C',  // 字母间加窄空格（U+2009），字距比普通空格小，接近原生九键
        fontSize: fonts.t9ButtonTextFontSize,
      },
    },
    t9ThreeButton: {
      name: 't9ThreeButton',
      params: {
        action: { character: '3' },
        swipeUpAction: { symbol: '3' },
        // 下滑：粘贴
        swipeDownAction: { shortcut: '#paste' },
        swipeDownText: '粘贴',
        text: 'D\u2009E\u2009F',  // 字母间加窄空格（U+2009），字距比普通空格小，接近原生九键
        fontSize: fonts.t9ButtonTextFontSize,
      },
    },
    t9FourButton: {
      name: 't9FourButton',
      params: {
        action: { character: '4' },
        swipeUpAction: { symbol: '4' },
        // 下滑：换行
        swipeDownAction: { shortcut: '#换行' },
        swipeDownText: '换行',
        text: 'G\u2009H\u2009I',  // 字母间加窄空格（U+2009），字距比普通空格小，接近原生九键
        fontSize: fonts.t9ButtonTextFontSize,
      },
    },
    t9FiveButton: {
      name: 't9FiveButton',
      params: {
        action: { character: '5' },
        swipeUpAction: { symbol: '5' },
        // 下滑：光标到行首
        swipeDownAction: { shortcut: '#行首' },
        swipeDownText: '行首',
        text: 'J\u2009K\u2009L',  // 字母间加窄空格（U+2009），字距比普通空格小，接近原生九键
        fontSize: fonts.t9ButtonTextFontSize,
      },
    },
    t9SixButton: {
      name: 't9SixButton',
      params: {
        action: { character: '6' },
        swipeUpAction: { symbol: '6' },
        // 下滑：光标到行尾
        swipeDownAction: { shortcut: '#行尾' },
        swipeDownText: '行尾',
        text: 'M\u2009N\u2009O',  // 字母间加窄空格（U+2009），字距比普通空格小，接近原生九键
        fontSize: fonts.t9ButtonTextFontSize,
      },
    },
    t9SevenButton: {
      name: 't9SevenButton',
      params: {
        action: { character: '7' },
        swipeUpAction: { symbol: '7' },
        // 下滑：全选
        swipeDownAction: { shortcut: '#selectText' },
        swipeDownText: '全选',
        text: 'P\u2009Q\u2009R\u2009S',  // 字母间加窄空格（U+2009），字距比普通空格小，接近原生九键
        fontSize: fonts.t9ButtonTextFontSize,
      },
    },
    t9EightButton: {
      name: 't9EightButton',
      params: {
        action: { character: '8' },
        swipeUpAction: { symbol: '8' },
        // 下滑：剪切
        swipeDownAction: { shortcut: '#cut' },
        swipeDownText: '剪切',
        text: 'T\u2009U\u2009V',  // 字母间加窄空格（U+2009），字距比普通空格小，接近原生九键
        fontSize: fonts.t9ButtonTextFontSize,
      },
    },
    t9NineButton: {
      name: 't9NineButton',
      params: {
        action: { character: '9' },
        swipeUpAction: { symbol: '9' },
        // 下滑：复制
        swipeDownAction: { shortcut: '#copy' },
        swipeDownText: '复制',
        text: 'W\u2009X\u2009Y\u2009Z',  // 字母间加窄空格（U+2009），字距比普通空格小，接近原生九键
        fontSize: fonts.t9ButtonTextFontSize,
      },
    },
    t9ZeroButton: {
      name: 't9ZeroButton',
      params: {
        action: { character: '0' },
        swipeUpAction: { symbol: '0' },
        fontSize: 20,
      },
    },

    t9RestInputButton: {
      name: 't9ResetInputButton',
      params: {
        // 常态：Emoji 功能键，点击切换到 Emoji 键盘（未在皮肤中定义 emojis 键盘，故使用系统内置 Emoji 键盘），
        // 键面与苹果原生九键一致，显示颜文字「^_^」（由下方 kaomoji 三层文字拼成）
        action: { keyboardType: 'emojis' },
        // 拼音预编辑状态：保留原「重输」功能，点击清空预编辑区的拼音
        preeditStateAction: { shortcut: '#重输' },
        preeditStateForegroundStyle: 't9ResetInputButtonPreeditForegroundStyle',
      },
      // 颜文字 ^_^ 的排版：两个 ^ 距按键中心的水平偏移（按键宽度的比例，按键约 60–66pt 宽，0.09 ≈ 6pt），
      // 数值越小越紧凑；eyeY / mouthY 为垂直位置（越小越靠上）。
      kaomoji: {
        eyeFontSize: 16,
        mouthFontSize: 14,
        eyeOffsetX: { portrait: 0.09, landscape: 0.09 },
        eyeY: 0.5,
        mouthY: 0.5,
      },
    },

    // 特殊功能键
    spaceButton: {
      name: 'spaceButton',
      params: {
        action: 'space',
        swipeUpAction: { shortcut: '#次选上屏' },
        systemImageName: 'space',
        // 打字中显示「选定」（不改 action，左右滑动空格仍可移动编码光标）；
        // 背景沿用 v1 行为切到字母键白底（九键 / 26 键本来就是白底，只影响数字键盘）
        preeditStateForegroundStyle: 'commitCandidateForegroundStyle',
        preeditStateBackgroundStyle: 'alphabeticButtonBackgroundStyle',
      },
    },

    tabButton: {
      name: 'tabButton',
      params: {
        action: 'tab',
        systemImageName: 'arrow.right.to.line',
      },
    },

    backspaceButton: {
      name: 'backspaceButton',
      params: {
        action: 'backspace',
        repeatAction: 'backspace',
        systemImageName: 'delete.left',
        highlightSystemImageName: 'delete.left.fill',
      },
    },

    // 九键、数字键盘的删除键：上滑清空、下滑撤销（26 键用上面的 backspaceButton，
    // 在 AlphabeticKeyboard.libsonnet 里另外合并了同样的上下滑动作）。
    // 九键和 26 键键面都不显示角标，swipeUpText / swipeDownText 目前不再用于键面，仅作说明保留。
    t9BackspaceButton: {
      name: 'backspaceButton',
      params: {
        action: 'backspace',
        repeatAction: 'backspace',
        systemImageName: 'delete.left',
        highlightSystemImageName: 'delete.left.fill',
        swipeUpAction: { shortcut: '#deleteText' },
        swipeUpText: '清空',
        swipeDownAction: { shortcut: '#undo' },
        swipeDownText: '撤销',
      },
    },

    shiftButton: {
      name: 'shiftButton',
      params: {
        systemImageName: 'shift',
        action: 'shift',
      },
      uppercasedParams: {
        systemImageName: 'shift.fill',
      },
      capsLockedParams: {
        systemImageName: 'capslock.fill',
      },
    },

    asciiModeButton: {
      name: 'asciiModeButton',
      params: {
        action: { shortcut: '#中英切换' },
        text: '中/英',
      },
    },

    dismissButton: {
      name: 'dismissButton',
      params: {
        action: 'dismissKeyboard',
        systemImageName: 'keyboard.chevron.compact.down',
      },
    },

    enterButton: {
      name: 'enterButton',
      params: {
        action: 'enter',
        swipeUpAction: {
          symbol: "\r\n"
        },
        // 颜色 / 禁用规则见 BasicStyle.newEnterButtonStateParams（Schema v2 states）
        text: '$returnKeyType',
      },
    },

    symbolicButton: {
      name: 'symbolicButton',
      params: {
        action: { keyboardType: 'symbolic' },
        text: '#@¥',
      },
    },

    numericButton: {
      name: 'numericButton',
      params: {
        action: { keyboardType: 'numeric' },
        text: '123',
      },
    },

    pinyinButton: {
      name: 'pinyinButton',
      params: {
        action: { keyboardType: 'pinyin' },
        text: '拼音',
      },
    },

    alphabeticButton: {
      name: 'alphabeticButton',
      params: {
        action: { keyboardType: 'alphabetic' },
        text: 'ABC',
      },
    },

    t9PinyinButton: {
      name: 't9PinyinButton',
      params: {
        action: { keyboardType: 'pinyin' },
        assetImageName: 'englishState2',
      },
    },

    otherKeyboardButton: {
      name: 'otherKeyboardButton',
      params: {
        action: 'nextKeyboard',
        systemImageName: 'globe',
      },
    },

    // 标点符号键

    // 连接号(减号)
    hyphenButton: {
      name: 'hyphenButton',
      params: {
        action: { character: '-' },
        swipeUpAction: { character: '——' },
      },
    },
    // 斜杠
    forwardSlashButton: {
      name: 'forwardSlashButton',
      params: {
        action: { character: '/' },
        swipeUpAction: { character: '?' },
      },
    },
    // 冒号
    colonButton: {
      name: 'colonButton',
      params: {
        action: { character: ':' },
      },
    },

    // 中文冒号
    chineseColonButton: {
      name: 'chineseColonButton',
      params: {
        action: { symbol: '：' },
      },
    },

    // 分号
    semicolonButton: {
      name: 'semicolonButton',
      params: {
        action: { character: ';' },
      },
    },

    // 中文分号
    chineseSemicolonButton: {
      name: 'chineseSemicolonButton',
      params: {
        action: { symbol: '；' },
        swipeUpAction: { symbol: '：' },
      },
    },

    // 左括号
    leftParenthesisButton: {
      name: 'leftParenthesisButton',
      params: {
        action: { symbol: '(' },
      },
    },

    // 右括号
    rightParenthesisButton: {
      name: 'rightParenthesisButton',
      params: {
        action: { symbol: ')' },
      },
    },

    // 中文左括号
    leftChineseParenthesisButton: {
      name: 'leftChineseParenthesisButton',
      params: {
        action: { symbol: '（' },
      },
    },

    // 中文右括号
    rightChineseParenthesisButton: {
      name: 'rightChineseParenthesisButton',
      params: {
        action: { symbol: '）' },
      },
    },

    // 美元符号
    dollarButton: {
      name: 'dollarButton',
      params: {
        action: { symbol: '$' },
      },
    },

    // 地址符号
    atButton: {
      name: 'atButton',
      params: {
        action: { symbol: '@' },
      },
    },

    // “ 双引号(有方向性的引号)
    leftCurlyQuoteButton: {
      name: 'leftCurlyQuoteButton',
      params: {
        action: { symbol: '“' },
      },
    },
    // ” 双引号(有方向性的引号)
    rightCurlyQuoteButton: {
      name: 'rightCurlyQuoteButton',
      params: {
        action: { symbol: '”' },
      },
    },
    // " 直引号(没有方向性的引号)
    straightQuoteButton: {
      name: 'straightQuoteButton',
      params: {
        action: { symbol: '"' },
      },
    },
    chineseCommaButton: {
      name: 'chineseCommaButton',
      params: {
        action: { symbol: '，' },
        swipeUpAction: { symbol: '《' },
      },
    },
    commaButton: {
      name: 'commaButton',
      params: {
        action: { symbol: ',' },
        swipeUpAction: { symbol: '.' },
      },
    },
    chinesePeriodButton: {
      name: 'chinesePeriodButton',
      params: {
        action: { symbol: '。' },
        swipeUpAction: { symbol: '》' },
      },
    },
    periodButton: {
      name: 'periodButton',
      params: {
        action: { symbol: '.' },
        preeditStateAction: { character: '.' },
        swipeUpAction: { character: ',' },
      },
    },
    // 顿号(只在中文中使用)
    ideographicCommaButton: {
      name: 'ideographicCommaButton',
      params: {
        action: { symbol: '、' },
        swipeUpAction: { symbol: '|' },
      },
    },
    // 中文问号
    chineseQuestionMarkButton: {
      name: 'questionMarkButton',
      params: {
        action: { symbol: '？' },
      },
    },
    // 英文问号
    questionMarkButton: {
      name: 'questionMarkEnButton',
      params: {
        action: { character: '?' },
      },
    },
    // 中文感叹号
    chineseExclamationMarkButton: {
      name: 'chineseExclamationMarkButton',
      params: {
        action: { symbol: '！' },
      },
    },
    // 英文感叹号
    exclamationMarkButton: {
      name: 'exclamationMarkButton',
      params: {
        action: { character: '!' },
      },
    },
    // ' 直撇号(单引号)
    apostropheButton: {
      name: 'apostropheButton',
      params: {
        action: { character: "'" },
      },
    },
    // 中文左单引号(有方向性的单引号)
    leftSingleQuoteButton: {
      name: 'leftSingleQuoteButton',
      params: {
        action: { symbol: '‘' },
        swipeUpAction: { symbol: '“' },
      },
    },
    // 中文右单引号(有方向性的单引号)
    rightSingleQuoteButton: {
      name: 'rightSingleQuoteButton',
      params: {
        action: { symbol: '’' },
      },
    },
    // 等号
    equalButton: {
      name: 'equalButton',
      params: {
        action: { character: '=' },
        swipeUpAction: { character: '+' },
      },
    },
    leftBracketButton: {
      name: 'leftBracketButton',
      params: {
        action: { symbol: '[' },
      },
    },
    rightBracketButton: {
      name: 'rightBracketButton',
      params: {
        action: { symbol: ']' },
      },
    },

    // 中文左中括号
    leftChineseBracketButton: {
      name: 'leftChineseBracketButton',
      params: {
        action: { symbol: '【' },
        swipeUpAction: { symbol: '「' },
      },
    },

    // 中文右中括号
    rightChineseBracketButton: {
      name: 'rightChineseBracketButton',
      params: {
        action: { symbol: '】' },
        swipeUpAction: { symbol: '」' },
      },
    },

    // 英文左大括号
    leftBraceButton: {
      name: 'leftBraceButton',
      params: {
        action: { symbol: '{' },
      },
    },

    // 英文右大括号
    rightBraceButton: {
      name: 'rightBraceButton',
      params: {
        action: { symbol: '}' },
      },
    },

    // 中文左大括号
    leftChineseBraceButton: {
      name: 'leftChineseBraceButton',
      params: {
        action: { symbol: '｛' },
      },
    },

    // 中文右大括号
    rightChineseBraceButton: {
      name: 'rightChineseBraceButton',
      params: {
        action: { symbol: '｝' },
      },
    },


    // 井号
    hashButton: {
      name: 'hashButton',
      params: {
        action: { symbol: '#' },
      },
    },

    // 百分号
    percentButton: {
      name: 'percentButton',
      params: {
        action: { symbol: '%' },
      },
    },

    // ^符号
    caretButton: {
      name: 'caretButton',
      params: {
        action: { symbol: '^' },
      },
    },

    // '*' 符号
    asteriskButton: {
      name: 'asteriskButton',
      params: {
        action: { character: '*' },
      },
    },

    // + 符号
    plusButton: {
      name: 'plusButton',
      params: {
        action: { character: '+' },
        swipeUpAction: { character: '=' },
      },
    },

    // _ 符号(下划线)
    underscoreButton: {
      name: 'underscoreButton',
      params: {
        action: { symbol: '_' },
      },
    },

    // —— 符号(破折号)
    emDashButton: {
      name: 'emDashButton',
      params: {
        action: { character: '—' },
      },
    },

    // \ 符号(反斜杠)
    backslashButton: {
      name: 'backslashButton',
      params: {
        action: { symbol: '\\' },
      },
    },

    // | 符号(竖线)
    verticalBarButton: {
      name: 'verticalBarButton',
      params: {
        action: { symbol: '|' },
      },
    },

    // ~ 符号
    tildeButton: {
      name: 'tildeButton',
      params: {
        action: { symbol: '~' },
      },
    },

    // < 符号(小于号)
    lessThanButton: {
      name: 'lessThanButton',
      params: {
        action: { symbol: '<' },
      },
    },

    // > 符号(大于号)
    greaterThanButton: {
      name: 'greaterThanButton',
      params: {
        action: { symbol: '>' },
      },
    },

    // 中文左书名号
    leftBookTitleMarkButton: {
      name: 'leftBookTitleMarkButton',
      params: {
        action: { symbol: '《' },
      },
    },

    // 中文右书名号
    rightBookTitleMarkButton: {
      name: 'rightBookTitleMarkButton',
      params: {
        action: { symbol: '》' },
      },
    },

    // € 符号(欧元符号)
    euroButton: {
      name: 'euroButton',
      params: {
        action: { symbol: '€' },
      },
    },

    // £ 符号(英镑符号)
    poundButton: {
      name: 'poundButton',
      params: {
        action: { symbol: '£' },
      },
    },

    // 人民币符号
    rmbButton: {
      name: 'rmbButton',
      params: {
        action: { symbol: '¥' },
      },
    },

    // & 符号(和号)
    ampersandButton: {
      name: 'ampersandButton',
      params: {
        action: { symbol: '&' },
      },
    },

    // · 中点符号
    middleDotButton: {
      name: 'middleDotButton',
      params: {
        action: { symbol: '·' },
      },
    },

    // …… 符号(省略号)
    ellipsisButton: {
      name: 'ellipsisButton',
      params: {
        action: { symbol: '…' },
      },
    },

    // ` 符号(重音符)
    graveButton: {
      name: 'graveButton',
      params: {
        action: { character: '`' },
        swipeUpAction: { character: '~' },
      },
    },

    // ± 符号(正负号)
    plusMinusButton: {
      name: 'plusMinusButton',
      params: {
        action: { symbol: '±' },
      },
    },

    // 「 中文左引号
    leftChineseAngleQuoteButton: {
      name: 'leftChineseAngleQuoteButton',
      params: {
        action: { symbol: '「' },
      },
    },

    // 」 中文右引号
    rightChineseAngleQuoteButton: {
      name: 'rightChineseAngleQuoteButton',
      params: {
        action: { symbol: '」' },
      },
    },

    // 返回上一个使用的键盘
    returnLastKeyboardButton: {
      name: 'returnLastKeyboardButton',
      params: {
        text: '返回',
        action: 'returnLastKeyboard',
      },
    },

    // 数字键盘符号列表
    numericSymbolsCollection: {
      name: 'numericSymbolsCollection',
      params: {
        type: 'numericSymbols',
        insets: { top: 8, left: 4, bottom: 4, right: 4 },
        backgroundStyle: 'systemButtonBackgroundStyle',
      },
    },

    t9SymbolsCollection: {
      name: 't9SymbolsCollection',
      params: {
        type: 't9Symbols',
        insets: { top: 8, left: 4, bottom: 4, right: 4 },
        backgroundStyle: 'systemButtonBackgroundStyle',
      },
    },

    // 数字键盘横向时全部部分视图
    numericCategorySymbolCollection: {
      name: 'numericCategorySymbolCollection',
      params: {
        type: 'categorySymbols',
        insets: { top: 4, left: 4, bottom: 4, right: 4 },
        backgroundStyle: 'systemButtonBackgroundStyle',
      },
    },

    t9CandidatesCollection: {
      name: 't9CandidatesCollection',
      params: {
        type: 'verticalCandidates',
        insets: { top: 4, left: 4, bottom: 4, right: 4 },
        backgroundStyle: 'systemButtonBackgroundStyle',
      },
    },
  },
}

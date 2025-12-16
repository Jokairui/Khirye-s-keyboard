# 中文输入法 - iOS Chinese Input Method App

一个简洁、高效的 iOS 中文拼音输入法应用。

## 功能特点

- 全拼输入支持
- 实时候选词显示
- 简洁美观的键盘界面
- 支持常用汉字和词组
- 轻量级设计

## 项目结构

```
ChineseKeyboard/                  # 主应用
├── AppDelegate.swift            # 应用委托
├── SceneDelegate.swift          # 场景委托
├── ViewController.swift         # 主界面控制器
└── Info.plist                   # 主应用配置文件

ChineseKeyboardExtension/         # 键盘扩展
├── KeyboardViewController.swift # 键盘主控制器
├── KeyboardView.swift           # 键盘视图
├── CandidateView.swift          # 候选词视图
├── PinyinEngine.swift           # 拼音引擎
├── ChineseDictionary.swift      # 中文词典
└── Info.plist                   # 扩展配置文件
```

## 在 Xcode 中设置项目

### 1. 创建新项目

1. 打开 Xcode，选择 "Create a new Xcode project"
2. 选择 "iOS" > "App"，点击 "Next"
3. 填写项目信息：
   - Product Name: `ChineseKeyboard`
   - Team: 选择你的开发者账号
   - Organization Identifier: 使用你的标识符（例如：`com.yourname`）
   - Interface: `Storyboard`
   - Language: `Swift`
4. 点击 "Next"，选择保存位置

### 2. 添加 Keyboard Extension

1. 在 Xcode 中，选择 File > New > Target
2. 选择 "Custom Keyboard Extension"
3. 点击 "Next"
4. 填写扩展信息：
   - Product Name: `ChineseKeyboardExtension`
   - Language: `Swift`
5. 点击 "Finish"
6. 在弹出的对话框中，点击 "Activate"

### 3. 导入源代码文件

#### 主应用文件：

1. 删除 Xcode 自动生成的 `ViewController.swift`（如果存在）
2. 将以下文件拖入 `ChineseKeyboard` 文件夹：
   - `AppDelegate.swift`
   - `SceneDelegate.swift`
   - `ViewController.swift`
   - `Info.plist`（替换现有文件）

#### 键盘扩展文件：

1. 删除 `ChineseKeyboardExtension` 文件夹中的 `KeyboardViewController.swift`
2. 将以下文件拖入 `ChineseKeyboardExtension` 文件夹：
   - `KeyboardViewController.swift`
   - `KeyboardView.swift`
   - `CandidateView.swift`
   - `PinyinEngine.swift`
   - `ChineseDictionary.swift`
   - `Info.plist`（替换现有文件）

### 4. 配置项目设置

#### Bundle Identifier 设置：

1. 选择项目根节点
2. 在 "Targets" 中选择 "ChineseKeyboard"
3. 在 "General" 标签页中，确保 Bundle Identifier 格式为：`com.yourname.ChineseKeyboard`
4. 选择 "ChineseKeyboardExtension" Target
5. 确保 Bundle Identifier 格式为：`com.yourname.ChineseKeyboard.ChineseKeyboardExtension`

#### 部署目标：

1. 将 "Deployment Target" 设置为 iOS 14.0 或更高版本

### 5. 删除 Storyboard 配置（因为我们使用纯代码）

1. 删除项目中的 `Main.storyboard` 文件
2. 在项目设置的 "General" 标签页中：
   - 找到 "Main Interface"，将其清空
3. 在 `Info.plist` 中：
   - 删除或注释 `UIMainStoryboardFile` 键值对
   - 删除或注释 `Main storyboard file base name` 键值对

## 构建和运行

### 1. 在模拟器或真机上运行

1. 选择目标设备（模拟器或真机）
2. 选择 "ChineseKeyboard" scheme
3. 点击运行按钮 (⌘R)

### 2. 在设备上启用键盘

1. 打开"设置" App
2. 进入"通用" > "键盘" > "键盘"
3. 点击"添加新键盘"
4. 在"第三方键盘"部分找到"中文输入法"
5. 点击选择

### 3. 使用键盘

1. 打开任意支持文本输入的应用（如备忘录）
2. 点击文本输入框，调出键盘
3. 长按键盘上的地球图标 🌐，选择"中文输入法"
4. 开始输入拼音，选择候选词

## 使用说明

### 基本操作

- **输入拼音**：点击字母键输入拼音
- **选择候选词**：在候选栏中点击想要的词
- **删除**：点击删除键 ⌫
- **空格**：输入拼音后按空格自动选择第一个候选词
- **换行**：点击换行键
- **切换键盘**：点击地球图标 🌐 切换到其他键盘

### 支持的功能

- 全拼输入
- 常用汉字和词组（包含数百个常用词）
- 候选词自动排序
- 前缀匹配

## 扩展词库

如果想要添加更多词汇，可以编辑 `ChineseDictionary.swift` 文件中的 `pinyinMap` 字典：

```swift
pinyinMap = [
    "pinyin": ["汉字1", "汉字2", "汉字3"],
    // 添加更多条目...
]
```

## 开发环境要求

- Xcode 14.0 或更高版本
- iOS 14.0 或更高版本
- Swift 5.0 或更高版本

## 真机测试要求

如需在真机上测试，你需要：

1. Apple Developer 账号（免费或付费均可）
2. 在 Xcode 中登录你的 Apple ID
3. 在项目设置中选择你的 Team
4. 在真机上信任开发者证书

## 注意事项

1. 第三方键盘在某些敏感输入框（如密码框）中可能不可用
2. 首次使用时需要在系统设置中启用键盘
3. 词库较小，主要用于演示和学习
4. 如需生产使用，建议：
   - 扩充词库
   - 添加智能联想功能
   - 实现用户词库
   - 优化性能

## 技术特点

- 纯 Swift 开发
- UIKit 界面
- 自定义键盘布局
- 拼音转汉字引擎
- 候选词实时显示

## 许可证

MIT License

## 贡献

欢迎提交 Issue 和 Pull Request！

## 相关资源

- [Apple Keyboard Extension 官方文档](https://developer.apple.com/documentation/uikit/keyboards_and_input/creating_a_custom_keyboard)
- [iOS 自定义键盘开发指南](https://developer.apple.com/library/archive/documentation/General/Conceptual/ExtensibilityPG/CustomKeyboard.html)

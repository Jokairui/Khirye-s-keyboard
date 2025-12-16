# 项目配置详细步骤

## 快速开始指南

本文档提供了详细的项目设置步骤，帮助你在 Xcode 中正确配置和运行这个中文输入法项目。

## 前提条件

- macOS 系统
- Xcode 14.0 或更高版本
- iOS 设备或模拟器（iOS 14.0+）
- Apple ID（用于真机测试）

## 详细配置步骤

### 第一步：创建 Xcode 项目

1. 打开 Xcode
2. 选择 **File > New > Project**（或使用快捷键 ⌘⇧N）
3. 在模板选择界面：
   - 选择 **iOS** 平台
   - 选择 **App** 模板
   - 点击 **Next**

4. 填写项目信息：
   ```
   Product Name: ChineseKeyboard
   Team: [选择你的 Team]
   Organization Identifier: com.yourname (替换为你的标识符)
   Bundle Identifier: 自动生成，应该是 com.yourname.ChineseKeyboard
   Interface: Storyboard
   Language: Swift
   ```

5. 取消勾选以下选项（如果有的话）：
   - Use Core Data
   - Include Tests

6. 点击 **Next**，选择保存位置（选择本项目的父目录）

### 第二步：添加 Keyboard Extension Target

1. 在 Xcode 项目导航器中，选择项目根节点（蓝色图标）
2. 点击左下角的 **+** 按钮（或选择 **File > New > Target**）
3. 在模板选择界面：
   - 在左侧选择 **iOS**
   - 找到并选择 **Custom Keyboard Extension**
   - 点击 **Next**

4. 填写扩展信息：
   ```
   Product Name: ChineseKeyboardExtension
   Team: [与主应用相同]
   Language: Swift
   ```

5. 点击 **Finish**
6. 在弹出的 "Activate ChineseKeyboardExtension scheme?" 对话框中点击 **Activate**

### 第三步：整理项目结构

#### 1. 清理主应用文件

1. 在项目导航器中找到 `ChineseKeyboard` 文件夹
2. 删除以下文件（选择 "Move to Trash"）：
   - `Main.storyboard`（如果存在）
   - `LaunchScreen.storyboard`（保留或删除都可以）

#### 2. 导入主应用源文件

1. 在 Finder 中打开本项目的 `ChineseKeyboard` 文件夹
2. 将以下文件拖入 Xcode 的 `ChineseKeyboard` 组：
   - `AppDelegate.swift`
   - `SceneDelegate.swift`
   - `ViewController.swift`

3. 在弹出的对话框中：
   - 勾选 **Copy items if needed**
   - 在 "Add to targets" 中只勾选 **ChineseKeyboard**
   - 点击 **Finish**

4. 替换 `Info.plist`：
   - 删除 Xcode 中的 `Info.plist`
   - 将本项目中的 `ChineseKeyboard/Info.plist` 拖入 Xcode

#### 3. 导入键盘扩展源文件

1. 删除 Xcode 自动生成的 `KeyboardViewController.swift`
2. 在 Finder 中打开本项目的 `ChineseKeyboardExtension` 文件夹
3. 将以下文件拖入 Xcode 的 `ChineseKeyboardExtension` 组：
   - `KeyboardViewController.swift`
   - `KeyboardView.swift`
   - `CandidateView.swift`
   - `PinyinEngine.swift`
   - `ChineseDictionary.swift`

4. 在弹出的对话框中：
   - 勾选 **Copy items if needed**
   - 在 "Add to targets" 中只勾选 **ChineseKeyboardExtension**
   - 点击 **Finish**

5. 替换 `Info.plist`：
   - 删除 Xcode 中 `ChineseKeyboardExtension` 的 `Info.plist`
   - 将本项目中的 `ChineseKeyboardExtension/Info.plist` 拖入 Xcode

### 第四步：配置项目设置

#### 1. 配置主应用

1. 在项目导航器中选择项目根节点
2. 在 TARGETS 列表中选择 **ChineseKeyboard**
3. 在 **General** 标签页：
   - **Display Name**: 中文输入法
   - **Bundle Identifier**: 确认为 `com.yourname.ChineseKeyboard`
   - **Deployment Info**:
     - iOS: 14.0 或更高
     - iPhone 和 iPad 都勾选
   - **App Icons and Launch Screen**:
     - 删除 Main Interface 的值（留空）

4. 在 **Info** 标签页：
   - 找到 "Application Scene Manifest"
   - 确认 Scene Configuration 存在

5. 在 **Build Settings** 标签页：
   - 搜索 "Info.plist File"
   - 确认路径为 `ChineseKeyboard/Info.plist`

#### 2. 配置键盘扩展

1. 在 TARGETS 列表中选择 **ChineseKeyboardExtension**
2. 在 **General** 标签页：
   - **Display Name**: 中文输入法
   - **Bundle Identifier**: 确认为 `com.yourname.ChineseKeyboard.ChineseKeyboardExtension`
   - **Deployment Info**: iOS 14.0 或更高

3. 在 **Build Settings** 标签页：
   - 搜索 "Info.plist File"
   - 确认路径为 `ChineseKeyboardExtension/Info.plist`

### 第五步：构建和测试

#### 1. 构建项目

1. 选择 scheme: **ChineseKeyboard**
2. 选择目标设备（模拟器或真机）
3. 点击 **Build** 按钮（⌘B）
4. 确认没有编译错误

#### 2. 运行应用

1. 点击 **Run** 按钮（⌘R）
2. 应用应该在设备上启动并显示设置说明界面

#### 3. 启用键盘

在 iOS 设备上：

1. 打开 **设置** App
2. 进入 **通用** > **键盘** > **键盘**
3. 点击 **添加新键盘...**
4. 在 "第三方键盘" 部分找到 **中文输入法**
5. 点击选择

#### 4. 测试键盘

1. 打开任意文本输入应用（如备忘录、Safari 等）
2. 点击文本输入框
3. 长按键盘上的 🌐 图标
4. 选择 **中文输入法**
5. 尝试输入拼音（如 "nihao"）
6. 查看候选词并选择

## 常见问题排查

### 问题 1: 编译错误 "Missing Info.plist"

**解决方案**：
1. 选择对应的 Target
2. 进入 Build Settings
3. 搜索 "Info.plist File"
4. 确认路径正确

### 问题 2: 键盘不显示

**解决方案**：
1. 确认已在系统设置中添加键盘
2. 检查 Bundle Identifier 是否正确
3. 重新安装应用
4. 重启设备

### 问题 3: "App installation failed"

**解决方案**：
1. 确认 Team 设置正确
2. 检查证书和 Provisioning Profile
3. 清理项目（Product > Clean Build Folder）
4. 重新构建

### 问题 4: 真机无法安装

**解决方案**：
1. 在 Xcode 中登录 Apple ID（Preferences > Accounts）
2. 选择项目 Target > Signing & Capabilities
3. 勾选 "Automatically manage signing"
4. 选择你的 Team
5. 在设备上信任开发者证书：设置 > 通用 > VPN与设备管理 > [你的证书] > 信任

### 问题 5: 候选词不显示

**检查**：
1. 确认 `ChineseDictionary.swift` 正确加载
2. 检查拼音输入是否正确
3. 查看控制台输出的调试信息

## 代码签名配置

### 自动签名（推荐）

1. 选择 Target
2. 进入 **Signing & Capabilities** 标签
3. 勾选 **Automatically manage signing**
4. 选择你的 **Team**
5. Xcode 会自动处理证书和 Provisioning Profile

### 手动签名（高级）

如果需要手动签名：
1. 取消勾选 "Automatically manage signing"
2. 选择对应的 Provisioning Profile
3. 确保证书有效且匹配 Bundle Identifier

## 调试技巧

### 1. 查看日志

在 `KeyboardViewController` 中添加打印语句：

```swift
print("Current pinyin: \(currentPinyin)")
print("Candidates: \(candidates)")
```

### 2. 使用断点

在关键函数设置断点来调试逻辑

### 3. 键盘扩展调试

1. 运行主应用
2. 切换到键盘
3. 在 Xcode 中选择 Debug > Attach to Process
4. 选择键盘扩展进程

## 性能优化建议

1. **词库加载**：考虑异步加载大词库
2. **候选词计算**：使用缓存减少重复计算
3. **UI 响应**：确保主线程流畅
4. **内存管理**：键盘扩展内存有限，注意优化

## 发布准备

如果要发布到 App Store：

1. 准备 App Store 资源（图标、截图、描述）
2. 配置 App Store Connect
3. 使用 Distribution 证书
4. 创建 Archive
5. 提交审核

## 下一步

- 扩展词库
- 添加用户自定义词库
- 实现智能联想
- 支持简拼输入
- 添加表情符号
- 实现云同步

## 支持

如遇到问题，请：
1. 检查 Xcode 控制台输出
2. 查看本文档的常见问题部分
3. 提交 Issue 到项目仓库

祝你开发顺利！

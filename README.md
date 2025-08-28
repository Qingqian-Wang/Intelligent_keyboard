# 智能中文输入法 iOS App

这是一个集成了 DeepSeek AI 的中文输入法应用，可以为用户提供智能的文本优化建议。

## 功能特点

- 🎯 **拼音输入**：支持基础的拼音到汉字转换
- 🤖 **AI 优化**：使用 DeepSeek API 提供智能文本优化建议
- 💾 **缓冲区设计**：用户按回车键后才会将文本插入到输入框
- 🔄 **实时建议**：输入超过5个字符后自动获取优化建议

## 项目结构

```
app/
├── app/                        # 主应用
│   ├── appApp.swift           # 应用入口
│   ├── ContentView.swift      # 主界面（API密钥配置）
│   ├── Info.plist            # 应用配置
│   └── app.entitlements      # 应用权限
├── ChineseKeyboard/           # 键盘扩展
│   ├── KeyboardViewController.swift  # 键盘主控制器
│   ├── Info.plist                   # 扩展配置
│   └── ChineseKeyboard.entitlements # 扩展权限
└── app.xcodeproj/            # Xcode 项目文件
```

## 配置步骤

### 1. 在 Xcode 中配置项目

1. 打开 `app.xcodeproj`
2. 添加键盘扩展 Target：
   - File → New → Target
   - 选择 iOS → Application Extension → Custom Keyboard Extension
   - 命名为 "ChineseKeyboard"
   - 确保 Bundle Identifier 为 `Oliver.app.ChineseKeyboard`
   - 将已创建的 `ChineseKeyboard` 文件夹中的文件添加到新的 Target

### 2. 配置 App Groups

1. 选择主应用 Target
2. 进入 Signing & Capabilities
3. 添加 "App Groups" capability
4. 创建或选择 `group.Oliver.app`
5. 对键盘扩展 Target 重复相同步骤

### 3. 配置项目设置

1. 主应用 Target 设置：
   - 确保 iOS Deployment Target 设置为 15.0 或更高
   - 在 Build Settings 中确保 Swift Language Version 为 5.0
   - 添加 entitlements 文件到项目中

2. 键盘扩展 Target 设置：
   - 确保 `ChineseKeyboard/Info.plist` 已正确配置
   - 添加 `ChineseKeyboard.entitlements` 到键盘扩展 Target
   - 设置 RequestsOpenAccess 为 YES（用于网络访问）

### 4. 获取 DeepSeek API 密钥

1. 访问 [DeepSeek 官网](https://www.deepseek.com)
2. 注册并获取 API 密钥
3. 在应用中输入并保存密钥

## 使用说明

### 安装键盘

1. 运行应用并输入 DeepSeek API 密钥
2. 前往 设置 → 通用 → 键盘 → 键盘
3. 点击"添加新键盘"
4. 选择"智能中文输入法"
5. 启用"允许完全访问"（用于 AI 功能）

### 使用键盘

1. **拼音输入**：输入拼音字母，候选词会显示在上方
2. **选择候选词**：
   - 点击候选词按钮选择
   - 按空格键选择第一个候选词
3. **AI 优化**：输入超过5个字符后会自动调用 AI 优化
4. **提交文本**：按回车键将缓冲区内容插入到输入框

### 键盘按键功能

- **字母键**：输入拼音
- **空格**：选择第一个候选词或插入空格
- **回车**：提交缓冲区文本
- **⌫**：删除字符
- **切换**：切换到下一个输入法
- **123**：切换数字键盘（待实现）
- **⇧**：大小写切换（待实现）

## 注意事项

1. **API 密钥安全**：请妥善保管您的 DeepSeek API 密钥
2. **网络要求**：AI 优化功能需要网络连接
3. **隐私保护**：输入内容仅用于 AI 优化，不会被存储或分享
4. **完全访问权限**：需要启用"允许完全访问"才能使用 AI 功能

## 待改进功能

- [ ] 更完整的拼音词库
- [ ] 数字键盘支持
- [ ] 符号键盘支持
- [ ] 大小写切换功能
- [ ] 更多 AI 优化选项
- [ ] 离线拼音输入支持
- [ ] 用户词库功能
- [ ] 输入历史记录

## 开发环境要求

- Xcode 16.0+
- iOS 18.0+
- Swift 5.0+

## 许可证

本项目仅供学习和参考使用。

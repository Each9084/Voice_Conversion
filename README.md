项目框架



```
lib/
├── main.dart                  # 应用入口
└── src/
    ├── core/                  # 全局通用底层配置（不依赖任何具体业务）
    │   ├── network/           # Dio 网络客户端配置（请求拦截器、Token管理）
    │   ├── theme/app_theme.dart             # 统一主题管理（白天/黑夜/Uber极简风色板）
    │   └── localization/      # 多语言国际化配置
    └── features/              # 业务功能模块划分（核心解耦区）
        ├── transcription/     # 核心功能：语音转文字
        │   ├── data/          # 数据层：网络API请求、录音文件转换
        │   ├── domain/        # 领域层：纯业务逻辑与数据模型（不含任何UI和第三方库）
        │   └── presentation/  # 表现层：Uber风格UI、灵动微动画、状态管理
        └── settings/          # 设置功能：字体、系统语言切换
```


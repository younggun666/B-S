# 流笺 · 企业审批系统

B/S 课程项目，面向研发、市场和财务部门的采购、差旅与报销审批。

## 设计资料

- [中期设计文档（PDF）](docs/design/design.pdf)
- [Typst 正文](docs/design/design.typ) · [双页封面](docs/design/cover.typ) · [模板](docs/design/template.typ) · [矢量图](docs/design/assets)

本次提交为设计资料，测试用例描述预期结果。应用尚未实现。课程要求管理员自定义流程模块由学生独立编程，不使用 AI 辅助编程。

## Windows 开发准备

在 PowerShell 中运行：

```powershell
git clone https://github.com/younggun666/B-S.git
cd B-S
Start-Process .\docs\design\design.pdf
```

阅读 PDF 无需开发工具。按中期设计，前端准备 Node.js 24、npm、Vue 3 和 Vite；后端准备 JDK 21、Maven 和 Spring Boot；使用 Docker Desktop（Linux 容器）运行 PostgreSQL 和 OCR 服务。移动端使用 Android Studio、Android SDK 和 Capacitor。邮件演示需要 SMTP 服务，凭据只存本地。

## Windows 重新编译

安装 Typst CLI，确认系统有宋体、微软雅黑和 Consolas。首次构建需联网获取模板引用的 Typst 包。保持目录结构，在仓库根目录执行：

```powershell
typst compile --input serif=SimSun --input "sans=Microsoft YaHei" --input mono=Consolas docs/design/design.typ design-local.pdf
```

如字体缺失，运行 `typst fonts` 查看可用字体并替换参数。跨平台字体差异可能改变分页。需要填写个人资料时，先把整个 `docs/design` 复制到仓库外，再修改副本中的 `cover.typ`。公开仓库不存放含个人信息的报告、课程原件或本机运行数据。

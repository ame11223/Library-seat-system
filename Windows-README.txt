Windows / VS Code 启动说明

本包取自上传压缩包中的 library-seat-reservation-repaired-mac.zip。
保留原项目代码，添加 Windows 脚本、Maven 3.9.9 和前端依赖锁文件。
完整系统是 Java + Vue；外层 app.py 是独立简化版，不要混用。

1. 在 Windows PowerShell 执行：
winget install --exact --id Microsoft.OpenJDK.17
winget install --exact --id OpenJS.NodeJS.LTS
若已经安装可跳过。没有 winget 可从 Microsoft OpenJDK 和 Node.js 官网安装。
完成后彻底关闭并重新打开 VS Code，使环境变量生效。

2. 解压本包。在 VS Code 选择“文件 > 打开文件夹”，打开 Library-seat-Windows。
应能同时看到 backend、frontend、tools 和三个 .cmd 文件。

3. “终端 > 新建终端”，依次验证：
java -version
node -v
npm.cmd -v
然后执行（首次需要网络）：
.\install-dependencies.cmd
出现 Dependencies installed successfully. 才表示安装成功。

4. 在第一个终端运行：
.\start-backend.cmd
等到 Started LibrarySeatApplication，保持窗口打开。
另建一个终端（项目根目录），运行：
.\start-frontend.cmd

5. 浏览器打开 http://localhost:5173
学生账号 20240001，密码 123456。
管理员账号 admin，密码 123456。
测试预约可选择明天 09:00–11:00。
停止运行：分别在两个终端按 Ctrl+C，出现终止批处理提示时输入 Y。

说明：
- 无须安装 Python 或 MySQL，默认数据库是 H2，运行后数据位于 backend/data。
- Maven 已放入 tools，启动脚本自动调用，不需要全局配置 mvn。
- VS Code 插件不是运行所必需的。
- 若端口 8080 或 5173 被占用，请先停止之前的项目终端。
- 若 JAVA_HOME 错误，设为实际 JDK 安装目录（不带 bin），然后重新打开 VS Code。
- 依赖需要在 Windows 本机下载；本包不包含 node_modules、Java 依赖缓存和 JDK/Node 安装程序。

验证记录：前端 npm install 与 npm run build 已通过。后端依赖下载已尝试，但当前环境缺少可用的 JDK 编译器，未完成后端编译和端到端运行验证。Windows 脚本未在 Windows 实机执行。

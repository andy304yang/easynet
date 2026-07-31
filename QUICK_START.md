# 快速启动指南

这是网易云音乐解锁服务器。支持解锁变灰歌曲，替换多个音源。

## 快速启动（推荐）

### 方式一：启动脚本（推荐）

```bash
bash START_PROJECT.sh
```

服务器将在 `http://127.0.0.1:8080` 和 `https://127.0.0.1:8081` 启动

首次运行时，脚本会在本机生成 HTTPS 证书并检查依赖。私钥不会提交到仓库。

### 方式二：手动使用源码

```bash
corepack yarn install --immutable
bash generate-cert.sh

# 开发模式（详细日志）
corepack yarn start:dev

# 生产模式
corepack yarn start
```

## 自定义参数

```bash
# 自定义端口
corepack yarn node src/app.js -p 9000:9001

# 指定监听地址
corepack yarn node src/app.js -a 127.0.0.1 -p 8080

# 设置上游代理
corepack yarn node src/app.js -u http://proxy.example.com:8080

# 强制网易服务器IP（用于跳过DNS解析）
corepack yarn node src/app.js -f 220.181.128.128

# 组合使用
corepack yarn node src/app.js -p 8080:8081 -a 127.0.0.1 --match-order kuwo kugou
```

## 完整参数说明

```
可用参数:
  -v, --version              显示版本号
  -p, --port <http:https>    指定服务器端口 (默认: 8080:8081)
  -a, --address <address>    指定服务器地址 (默认: 0.0.0.0)
  -u, --proxy-url <url>      上游代理地址
  -f, --force-host <host>    强制网易服务器IP
  -o, --match-order <src...> 设置音源优先级
  -t, --token <token>        代理认证令牌
  -e, --endpoint <url>       虚拟端点地址
  -s, --strict               启用代理限制
  -c, --cnrelay <cnrelay>    大陆中继配置
  -h, --help                 显示帮助信息
```

## 音源优先级示例

```bash
# 优先使用 kuwo 和 kugou
corepack yarn node src/app.js -o kuwo kugou

# 支持的音源:
# qq, netease, kugou, kuwo, migu, bilibili, ytdlp 等
```

## 配置系统代理

### Windows

1. 打开系统设置 → 网络和Internet → 代理
2. 手动设置代理: `127.0.0.1:8080`

### macOS

1. 系统偏好设置 → 网络 → 高级
2. 代理标签页，HTTP代理: `127.0.0.1:8080`

### Linux

```bash
# 临时设置
export http_proxy=http://127.0.0.1:8080
export https_proxy=http://127.0.0.1:8080
```

## 网易云客户端配置

将网易云音乐客户端代理设置为：

- HTTP 代理: `127.0.0.1:8080`
- HTTPS 代理: `127.0.0.1:8081`

## 环境变量

```bash
# 启用本地VIP (true / cvip / svip)
ENABLE_LOCAL_VIP=true corepack yarn node src/app.js

# 启用本地SVIP (含高级音效)
ENABLE_LOCAL_VIP=svip corepack yarn node src/app.js

# 指定本地VIP的用户ID（逗号分隔）
LOCAL_VIP_UID=123456,789012 ENABLE_LOCAL_VIP=true corepack yarn node src/app.js

# 阻止广告
BLOCK_ADS=true corepack yarn node src/app.js

# 禁用升级检查
DISABLE_UPGRADE_CHECK=true corepack yarn node src/app.js

# 设置日志级别 (debug / info / warn / error)
LOG_LEVEL=debug corepack yarn node src/app.js

# 最少比特率限制 (单位: bps)
MIN_BR=320000 corepack yarn node src/app.js
```

## 使用脚本启动

```bash
# 运行脚本
bash START_PROJECT.sh

# 指定端口运行
bash START_PROJECT.sh 9000 9001
```

## Docker 方式

```bash
docker-compose up
```

## 常见问题

**Q: 启动时提示DNS错误？**
A: 使用 `-f` 参数指定网易服务器IP，例如: `corepack yarn node src/app.js -f 220.181.128.128`

**Q: 如何只支持某些音源？**
A: 使用 `-o` 参数，例如: `corepack yarn node src/app.js -o kuwo kugou migu`

**Q: 如何查看详细日志？**
A: 使用 `LOG_LEVEL=debug` 环境变量

**Q: 支持哪些操作系统？**
A: Windows, macOS, Linux 都支持

## 更多信息

- GitHub: https://github.com/andy304yang/easynet
- 报告问题: https://github.com/andy304yang/easynet/issues

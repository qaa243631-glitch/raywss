# V2Ray WSS (WebSocket + TLS) One-Click Installation Script
# V2Ray WSS (WebSocket + TLS) 一键安装脚本

> **Compatibility / 兼容性**: Ubuntu 22.04 / 24.04, Debian 10+
>
> This project works well on Debian 10+ systems and has been adapted for Ubuntu 22.04 and Ubuntu 24.04.
> 本项目适用于 Debian 10+ 系统，并已适配 Ubuntu 22.04 和 Ubuntu 24.04。

## 📖 Introduction / 简介

This script automates the deployment of a V2Ray proxy server using the **VLESS + WebSocket + TLS + Web + CDN** architecture. It is designed to be robust, secure, and hard to detect.
本脚本自动化部署基于 **VLESS + WebSocket + TLS + Web + CDN** 架构的 V2Ray 代理服务器。该架构旨在提供稳健、安全且难以检测的代理服务。

### 🏗️ Architecture Diagram / 架构图

```mermaid
graph LR
    User(User / Client) -->|HTTPS / WSS| CDN[Cloudflare / CDN (Optional)]
    CDN -->|HTTPS| VPS[VPS Server]
    subgraph VPS Server
        Caddy[Caddy Web Server]
        V2Ray[V2Ray Core]
        DummySite[Camouflage Site / 伪装网站]
    end
    
    VPS --> Caddy
    Caddy --"Path: /secretpath"--> V2Ray
    Caddy --"Other Paths"--> DummySite
```

## 🔑 Key Terms / 关键术语

Here are some key concepts used in this project, explained simply:
以下是本项目中使用的关键概念的简单解释：

| Term (术语) | Explanation (解释) |
| :--- | :--- |
| **V2Ray** | A powerful network proxy tool that helps you bypass network restrictions and protect your privacy. <br> 一个强大的网络代理工具，帮助你绕过网络限制并保护隐私。 |
| **VLESS** | A lightweight protocol used by V2Ray. It is efficient because it doesn't duplicate encryption when used with TLS. <br> V2Ray 使用的一种轻量级协议。因为它与 TLS 一起使用时不重复加密，所以效率很高。 |
| **WebSocket (WS)** | A communication protocol that looks like normal web traffic. It allows the proxy traffic to pass through firewalls that allow web browsing. <br> 一种看起来像普通 Web 流量的通信协议。它允许代理流量穿过允许 Web 浏览的防火墙。 |
| **TLS** | **Transport Layer Security**. It encrypts your data so no one (not even the firewall) can see what you are sending. It makes the traffic look like HTTPS. <br> **传输层安全**。它加密你的数据，所以没人（甚至防火墙）能看到你发送的内容。它使流量看起来像 HTTPS。 |
| **Caddy** | A modern web server that automatically handles HTTPS certificates. It acts as a **Reverse Proxy**. <br> 一个自动处理 HTTPS 证书的现代 Web 服务器。它充当**反向代理**。 |
| **Reverse Proxy (反向代理)** | A server (Caddy) that sits in front of V2Ray. It looks like a normal website to outsiders, but forwards specific traffic (hidden path) to V2Ray. <br> 位于 V2Ray 前面的服务器 (Caddy)。对外人来说它看起来像一个普通网站，但会将特定流量（隐藏路径）转发给 V2Ray。 |
| **BBR** | A technology developed by Google to make your network connection faster and more stable. <br> Google 开发的一种技术，可以使你的网络连接更快、更稳定。 |
| **UUID** | **Universally Unique Identifier**. A long string of random characters that acts like a **password** for your V2Ray connection. <br> **通用唯一识别码**。一长串随机字符，充当 V2Ray 连接的**密码**。 |

## 🚀 Installation / 安装

1.  **Download the script / 下载脚本**:
    Clone this repository or download the files to your server.
    克隆此仓库或将文件下载到您的服务器。

2.  **Run the script / 运行脚本**:
    Navigate to the `v2ray_wss_ubuntu_debian` folder and run `install.sh`.
    进入 `v2ray_wss_ubuntu_debian` 文件夹并运行 `install.sh`。

    ```bash
    cd v2ray_wss_ubuntu_debian
    chmod +x install.sh
    sudo ./install.sh
    ```

3.  **Follow the prompts / 按照提示操作**:
    The script will ask for:
    脚本会询问：
    *   **Domain**: Your domain name (pointed to the server IP). <br> **域名**: 您的域名（已指向服务器 IP）。
    *   **Network Stack**: IPv4 or IPv6. <br> **网络栈**: IPv4 或 IPv6。
    *   **UUID**: (Optional) Press Enter to generate a random one. <br> **UUID**: (可选) 按回车生成随机 UUID。
    *   **Path**: (Optional) The secret path for V2Ray. <br> **路径**: (可选) V2Ray 的秘密路径。
    *   **Camouflage Site**: A legitimate website to mimic (e.g., a blog). <br> **伪装网站**: 用来模仿的合法网站（例如博客）。

## 📝 Features / 功能

*   **OS Detection**: Automatically detects Debian 10+ or Ubuntu 22.04/24.04.
    **系统检测**: 自动检测 Debian 10+ 或 Ubuntu 22.04/24.04。
*   **Automatic BBR**: Enables BBR congestion control for better speed.
    **自动 BBR**: 开启 BBR 拥塞控制以获得更好的速度。
*   **Auto HTTPS**: Caddy automatically obtains and renews SSL certificates.
    **自动 HTTPS**: Caddy 自动获取并更新 SSL 证书。
*   **Firewall Config**: Includes `close-firewall.sh` to reset firewall rules if needed.
    **防火墙配置**: 包含 `close-firewall.sh` 以在需要时重置防火墙规则。
*   **IPv6 Support**: Handling for IPv6-only or Dual-stack servers.
    **IPv6 支持**: 支持仅 IPv6 或双栈服务器。

## 📂 File Structure / 文件结构

*   `install.sh`: Main installation script. / 主安装脚本。
*   `getip.sh`: Helper script to detect server IP. / 检测服务器 IP 的辅助脚本。
*   `close-firewall.sh`: Utility to clear firewall rules. / 清除防火墙规则的工具。
*   `disable-ipv6.sh`: Utility to disable IPv6. / 禁用 IPv6 的工具。
*   `get_api_version`: Helper to get latest versions. / 获取最新版本的工具。

## ⚠️ Important Notes / 注意事项

*   **Domain**: You must have a domain name resolved to your server's IP address before running the script.
    **域名**: 运行脚本前，您必须拥有一个解析到服务器 IP 地址的域名。
*   **Cloudflare**: If using Cloudflare DNS, set the proxy status to "DNS Only" (Grey Cloud) during installation. You can enable the proxy (Orange Cloud) after installation is successful.
    **Cloudflare**: 如果使用 Cloudflare DNS，安装期间请将代理状态设置为 "仅 DNS" (灰云)。安装成功后可以开启代理 (橙云)。

---
**Enjoy your private and secure internet!**
**享受您的私密安全网络！**

gh repo create raywss --public --source=. --remote=origin

git remote set-url origin git@github.com-personal:qaa243631-glitch/raywss.git
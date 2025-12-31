
# Stop and disable firewalld (common on CentOS/RHEL/Fedora)
# 停止并禁用 firewalld (常见于 CentOS/RHEL/Fedora)
systemctl stop firewalld.service
systemctl disable firewalld.service

# Disable SELinux temporarily (common on CentOS/RHEL/Fedora)
# 临时禁用 SELinux (常见于 CentOS/RHEL/Fedora)
# setenforce might not be installed on Debian/Ubuntu, ignore errors
setenforce 0 2>/dev/null

# Disable UFW (Uncomplicated Firewall) (common on Ubuntu/Debian)
# 禁用 UFW (常见于 Ubuntu/Debian)
ufw disable

# Configure iptables to accept all traffic
# 配置 iptables 允许所有流量
# Set default policies to ACCEPT / 设置默认策略为接受
iptables -P INPUT ACCEPT
iptables -P FORWARD ACCEPT
iptables -P OUTPUT ACCEPT

# Flush all rules / 清空所有规则
iptables -t nat -F
iptables -t mangle -F 
iptables -F
iptables -X

# Save iptables rules (if netfilter-persistent is installed)
# 保存 iptables 规则 (如果安装了 netfilter-persistent)
netfilter-persistent save 2>/dev/null

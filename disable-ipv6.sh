# Disable IPv6 / 禁止 IPv6
# This script modifies sysctl.conf to disable IPv6 on all interfaces.
# 此脚本修改 sysctl.conf 以禁用所有接口上的 IPv6。
echo
echo -e "$yellow Disabling IPv6 / 禁止ipv6 $none"
echo "----------------------------------------------------------------"

# Remove existing IPv6 disable configurations to avoid duplicates
# 删除现有的 IPv6 禁用配置以避免重复
sed -i '/net.ipv6.conf.all.disable_ipv6/d' /etc/sysctl.conf
sed -i '/net.ipv6.conf.default.disable_ipv6/d' /etc/sysctl.conf
sed -i '/net.ipv6.conf.lo.disable_ipv6/d' /etc/sysctl.conf

# Add configurations to disable IPv6
# 添加禁用 IPv6 的配置
echo "net.ipv6.conf.all.disable_ipv6=1" >>/etc/sysctl.conf
echo "net.ipv6.conf.default.disable_ipv6=1" >>/etc/sysctl.conf
echo "net.ipv6.conf.lo.disable_ipv6=1" >>/etc/sysctl.conf

# Apply sysctl changes
# 应用 sysctl 更改
sysctl -p >/dev/null 2>&1

echo
echo -e "$green IPv6 Disabled / IPv6 已禁用 $none"
echo

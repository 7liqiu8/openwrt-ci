#!/bin/bash
set -e

echo "===== 开始 拉取额外插件 ====="


git clone --depth=1 https://github.com/EasyTier/luci-app-easytier.git package/luci-app-easytier || exit 1

echo "===== 结束 拉取easytier ====="

echo "===== 结束 拉取额外插件 ====="



#  修改 IP 和主机名
sed -i 's/192.168.1.1/10.10.10.3/g' package/base-files/files/bin/config_generate
#sed -i "s/ImmortalWrt/OpenWrt/g" package/base-files/files/bin/config_generate

#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Modify default IP
sed -i 's/192.168.1.1/192.168.5.1/g' package/base-files/files/bin/config_generate

# Modify default theme
#sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile

# Modify hostname
sed -i "s/hostname='OpenWrt'/hostname='Okay'/" package/base-files/files/bin/config_generate

# 更新 golang，解决 geoview 等 Go 包要求的 Go 版本过新的问题
# rm -rf feeds/packages/lang/golang
# git clone --depth 1 https://github.com/sbwml/packages_lang_golang -b 26.x feeds/packages/lang/golang

# 更新 golang，解决 geoview 等 Go 包要求的 Go 版本过新的问题
if git clone --depth 1 -b 26.x https://github.com/sbwml/packages_lang_golang /tmp/golang_new; then
    rm -rf feeds/packages/lang/golang
    mv /tmp/golang_new feeds/packages/lang/golang
else
    echo "警告：golang 克隆失败，继续使用 feeds 自带版本"
fi

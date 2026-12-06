#!/bin/sh

rm -fv /etc/udev/rules.d/90-px4.rules
install -D -v -m 644 ./etc/99-px4video.rules /etc/udev/rules.d/99-px4video.rules
install -D -v -m 644 ./etc/it930x-firmware.bin /lib/firmware/it930x-firmware.bin

# 標準の smsusb が PX-S1UD / PX-Q1UD を先に bind すると px4_drv が使えないため、自動ロードを止める。
install -D -v -m 644 ./etc/px4-siano-blacklist.conf /etc/modprobe.d/px4-siano-blacklist.conf
# すでにロード済みで使われていなければ外す。使用中 (受信中) の場合は外れないので、
# 再起動か、手動での unbind が必要になる。録画を妨げないよう強制はしない。
modprobe -r smsdvb smsusb 2>/dev/null || true

# Siano RIO のファームウェア。linux-firmware などが既に配置していれば上書きしない。
if [ ! -e /lib/firmware/isdbt_rio.inp ] && [ -f ./winusb/pkg/DriverHost_PX4/isdbt_rio.inp ]; then
    install -D -v -m 644 ./winusb/pkg/DriverHost_PX4/isdbt_rio.inp /lib/firmware/isdbt_rio.inp
fi

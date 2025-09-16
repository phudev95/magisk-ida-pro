#!/system/bin/sh
MODPATH=${0%/*}
PATH=$PATH:/data/adb/ap/bin:/data/adb/magisk:/data/adb/ksu/bin

# log
exec 2> $MODPATH/logs/action.log
set -x

. $MODPATH/utils.sh

[ -f $MODPATH/disable ] && {
    echo "[-] IDA Pro android_server is disabled"
    string="description=Automatically deploys and manages IDA Pro Android server for remote debugging and reverse engineering on Android devices: ❌ (failed)"
    sed -i "s/^description=.*/$string/g" $MODPATH/module.prop
    sleep 1
    exit 0
}

result="$(busybox pgrep 'android_server')"
if [ $result -gt 0 ]; then
    echo "[-] Stopping IDA Pro android_server..."
    busybox kill -9 $result
else
    echo "[-] Starting IDA Pro android_server..."
    android_server &
fi

sleep 1

check_android_server_is_up 1

#EOF

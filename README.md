# MagiskIDA

> [IDA Pro](https://hex-rays.com/ida-pro/) is a powerful disassembler and debugger used for reverse engineering

> [MagiskIDA](https://github.com/phudev95/magisk-ida-pro) lets you run IDA Pro's android_server on boot with [Magisk](https://github.com/topjohnwu/Magisk)

## Supported architectures

- `arm64`, `arm`, `x86`, `x86_64`

## Features

- Automatically starts IDA Pro's android_server on boot
- Supports all Android architectures
- Easy control through Magisk/KernelSU/APatch
- Proper process management and monitoring

## Usage

1. Install the module through Magisk/KernelSU/APatch
2. The android_server will start automatically on boot
3. Connect from IDA Pro using the device's IP address
4. Default port is typically 23946

## Uninstall

1. Open Magisk/KernelSU/APatch app
2. Find "MagiskIDA" module in the modules list
3. Tap the remove/trash button
4. Reboot your device
5. The android_server process will be automatically stopped and cleaned up

## For issues and more information

Check the project repository for troubleshooting and updates

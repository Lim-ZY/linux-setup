#!/bin/sh
# for Qualcomm QCNFA765 on ThinkPad T16 network down after sleep issue

DEV="0000:02:00.0"

case "$1" in
	post)
		echo 1 > /sys/bus/pci/devices/$DEV/reset
		;;
esac

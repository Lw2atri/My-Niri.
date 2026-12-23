#!/usr/bin/env python3

import evdev
import subprocess
import signal
import sys
import os
from evdev import ecodes

# نفس جهاز الكيبورد/الماوس الذي فيه الزر
DEVICE_PATH = "/dev/input/event4"

# الزر الذي تريد استخدامه لتشغيل/إيقاف Push-to-Talk
# BTN_SIDE = الزر الجانبي الأول في كثير من الماوسات
BUTTON = ecodes.KEY_RIGHTALT

# غيّر هذا إلى مكان push_to_talk.py عندك
SCRIPT = "/home/lw2atri/.config/scriptes/push-to-talk.py"

process = None


def start_ptt():
    global process

    if process is not None and process.poll() is None:
        return

    process = subprocess.Popen(
        [sys.executable, SCRIPT],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )

    print("Push-to-Talk: ON")


def stop_ptt():
    global process

    if process is None or process.poll() is not None:
        process = None
        return

    process.terminate()

    try:
        process.wait(timeout=2)
    except subprocess.TimeoutExpired:
        process.kill()

    process = None
    print("Push-to-Talk: OFF")


def toggle():
    if process is None or process.poll() is not None:
        start_ptt()
    else:
        stop_ptt()


def cleanup(signum=None, frame=None):
    stop_ptt()
    sys.exit(0)


signal.signal(signal.SIGINT, cleanup)
signal.signal(signal.SIGTERM, cleanup)


try:
    device = evdev.InputDevice(DEVICE_PATH)
    print(f"Controller using: {device.name} ({DEVICE_PATH})")
except Exception as e:
    print(f"Could not open {DEVICE_PATH}: {e}")
    sys.exit(1)


for event in device.read_loop():

    if event.type == ecodes.EV_KEY and event.code == BUTTON:

        # key down
        if event.value == 1:
            toggle()

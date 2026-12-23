#!/usr/bin/env python3

import evdev
import subprocess
import signal
import sys
from evdev import ecodes

DEVICE_PATH = "/dev/input/event2"
# BUTTON = ecodes.BTN_EXTRA
BUTTON = ecodes.BTN_SIDE

def mute(muted):
    subprocess.run(
        [
            "wpctl",
            "set-mute",
            "@DEFAULT_AUDIO_SOURCE@",
            "1" if muted else "0"
        ],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL
    )

def cleanup(signum=None, frame=None):
    mute(True)
    sys.exit(0)

signal.signal(signal.SIGINT, cleanup)
signal.signal(signal.SIGTERM, cleanup)

mute(True)

try:
    device = evdev.InputDevice(DEVICE_PATH)
    print(f"Using device: {device.name} ({DEVICE_PATH})")
except Exception as e:
    print(f"Could not open {DEVICE_PATH}: {e}")
    sys.exit(1)

try:
    for event in device.read_loop():
        if event.type == ecodes.EV_KEY and event.code == BUTTON:
            if event.value == 1:
                mute(False)
            elif event.value == 0:
                mute(True)
finally:
    mute(True)

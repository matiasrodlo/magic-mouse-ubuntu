#!/bin/bash

# Default configuration
SCROLL_SPEED=12
EMULATE_SCROLL=Y
EMULATE_3BUTTON=Y
MIDDLE_CLICK_3FINGER=Y
SCROLL_ACCELERATION=Y

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print status messages
print_status() {
    echo -e "${GREEN}[+]${NC} $1"
}

# Function to print error messages
print_error() {
    echo -e "${RED}[-]${NC} $1"
}

# Function to print warning messages
print_warning() {
    echo -e "${YELLOW}[!]${NC} $1"
}

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    print_error "Please run as root or with sudo"
    exit 1
fi

# Check if we're on Linux
if [ "$(uname)" != "Linux" ]; then
    print_error "This script is designed to run on Linux systems only"
    exit 1
fi

# Check if required commands are available
for cmd in modprobe lsmod; do
    if ! command -v $cmd &> /dev/null; then
        print_error "Required command '$cmd' not found"
        exit 1
    fi
done

# Check if bluetoothctl is available
if command -v bluetoothctl &> /dev/null; then
    # Check if Magic Mouse is connected
    if ! bluetoothctl devices | grep -q "Magic Mouse"; then
        print_warning "Magic Mouse not detected. Please ensure it's connected via Bluetooth."
        exit 1
    fi
else
    print_warning "bluetoothctl not found. Skipping Bluetooth device check."
fi

# Check if hid-magicmouse module exists
if ! modinfo hid-magicmouse &> /dev/null; then
    print_error "hid-magicmouse kernel module not found. Please ensure it's installed."
    exit 1
fi

# Unload the module if it's loaded
if lsmod | grep -q "hid_magicmouse"; then
    print_status "Unloading hid-magicmouse module..."
    modprobe -r hid-magicmouse || {
        print_error "Failed to unload hid-magicmouse module"
        exit 1
    }
fi

# Load the module with configuration
print_status "Loading hid-magicmouse module with configuration..."
modprobe hid-magicmouse \
    emulate_scroll_wheel=$EMULATE_SCROLL \
    emulate_3button=$EMULATE_3BUTTON \
    middle_click_3finger=$MIDDLE_CLICK_3FINGER \
    scroll_acceleration=$SCROLL_ACCELERATION \
    scroll_speed=$SCROLL_SPEED || {
    print_error "Failed to load hid-magicmouse module"
    exit 1
}

# Verify module is loaded
if lsmod | grep -q "hid_magicmouse"; then
    print_status "Magic Mouse configuration applied successfully!"
    print_status "Scroll speed: $SCROLL_SPEED"
    print_status "Scroll acceleration: $SCROLL_ACCELERATION"
    print_status "Three-finger middle click: $MIDDLE_CLICK_3FINGER"
else
    print_error "Failed to verify module loading"
    exit 1
fi


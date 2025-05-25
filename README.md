# Magic Mouse 2 Ubuntu

A simple solution to enable full functionality of the Magic Mouse 2 on Ubuntu systems, including smooth scrolling and gesture support.

<img src="https://github.com/matiasrodlo/magic-mouse-ubuntu/assets/52969662/db06c8de-5ee5-4ca0-8a79-3ad5887ac5a4" alt="Magic Mouse Gestures">

## Features

- Smooth scrolling with adjustable speed
- Middle-click functionality
- Three-finger gesture support
- Scroll acceleration
- Customizable scroll speed

## Prerequisites

- Ubuntu (tested on Ubuntu 20.04 and later)
- Magic Mouse 2
- Bluetooth connectivity
- Sudo privileges

## Installation

1. **Clone the Repository:**
   ```bash
   git clone https://github.com/matiasrodlo/magic-mouse-ubuntu.git
   cd magic-mouse-ubuntu
   ```

2. **Set Up the Script:**
   ```bash
   chmod +x scroll.sh
   mv scroll.sh ~/scroll.sh
   ```

3. **Configure Alias:**
   Add the following line to your `~/.bashrc`:
   ```bash
   alias scroll='~/scroll.sh'
   ```
   Then reload your shell configuration:
   ```bash
   source ~/.bashrc
   ```

## Configuration Options

The script supports the following parameters that can be modified in `scroll.sh`:

| Parameter | Description | Default | Options |
|-----------|-------------|---------|---------|
| `SCROLL_SPEED` | Controls the speed of scrolling | 12 | 1-20 (higher = faster) |
| `EMULATE_SCROLL` | Enables scroll wheel emulation | Y | Y/N |
| `EMULATE_3BUTTON` | Enables three-button mouse emulation | Y | Y/N |
| `MIDDLE_CLICK_3FINGER` | Enables middle-click with three-finger gesture | Y | Y/N |
| `SCROLL_ACCELERATION` | Enables scroll acceleration | Y | Y/N |

### Advanced Configuration

To modify these settings:

1. Open `scroll.sh` in a text editor
2. Locate the configuration section at the top of the file
3. Adjust the values according to your preferences
4. Save the file and run the script again

Example configuration:
```bash
# Custom configuration
SCROLL_SPEED=15              # Faster scrolling
EMULATE_SCROLL=Y            # Enable scroll wheel
EMULATE_3BUTTON=Y           # Enable three-button mode
MIDDLE_CLICK_3FINGER=Y      # Enable three-finger middle click
SCROLL_ACCELERATION=N       # Disable scroll acceleration
```

## Usage Examples

### Basic Usage
```bash
sudo ./scroll.sh
```

### Checking Mouse Connection
```bash
bluetoothctl devices | grep "Magic Mouse"
```

### Manual Module Management
```bash
# Unload module
sudo modprobe -r hid-magicmouse

# Load module with custom speed
sudo modprobe hid-magicmouse scroll_speed=15
```

## Troubleshooting

### Common Issues and Solutions

1. **Mouse Not Detected**
   - Ensure Bluetooth is enabled
   - Check if the mouse is in pairing mode
   - Try re-pairing the device
   - Verify with `bluetoothctl devices`

2. **Scrolling Not Working**
   - Check if the module is loaded: `lsmod | grep hid-magicmouse`
   - Try adjusting the scroll speed
   - Ensure `EMULATE_SCROLL=Y` is set

3. **Gestures Not Working**
   - Verify `EMULATE_3BUTTON=Y` is set
   - Check if `MIDDLE_CLICK_3FINGER=Y` is enabled
   - Try reconnecting the mouse

4. **Module Loading Issues**
   ```bash
   # Check module status
   lsmod | grep hid-magicmouse
   
   # Force reload module
   sudo modprobe -r hid-magicmouse
   sudo modprobe hid-magicmouse
   ```

5. **Bluetooth Connection Problems**
   ```bash
   # Reset Bluetooth service
   sudo systemctl restart bluetooth
   
   # Check Bluetooth status
   systemctl status bluetooth
   ```

### Debug Mode

To enable debug output, run the script with bash debug mode:
```bash
bash -x ./scroll.sh
```

## Contributing

Feel free to open issues or submit pull requests for any improvements or bug fixes.

## License

This project is open source and available under the MIT License.

## Acknowledgments

- Thanks to the Linux kernel developers for the `hid-magicmouse` module
- Inspired by various community solutions for Magic Mouse support on Linux

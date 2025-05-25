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

## Usage

1. Connect your Magic Mouse 2 via Bluetooth
2. Open a terminal and run:
   ```bash
   scroll
   ```

## Configuration Options

The script supports the following parameters:

- `emulate_scroll_wheel=Y`: Enables scroll wheel emulation
- `emulate_3button=Y`: Enables three-button mouse emulation
- `middle_click_3finger=Y`: Enables middle-click with three-finger gesture
- `scroll_acceleration=Y`: Enables scroll acceleration
- `scroll_speed=12`: Sets scroll speed (adjustable value)

To modify these settings, edit the `scroll.sh` script and adjust the parameters as needed.

## Troubleshooting

If you encounter issues:

1. Ensure the Magic Mouse 2 is properly paired via Bluetooth
2. Check if the `hid-magicmouse` module is loaded:
   ```bash
   lsmod | grep hid-magicmouse
   ```
3. Try unloading and reloading the module manually:
   ```bash
   sudo modprobe -r hid-magicmouse
   sudo modprobe hid-magicmouse
   ```

## Contributing

Feel free to open issues or submit pull requests for any improvements or bug fixes.

## License

This project is open source and available under the MIT License.

## Acknowledgments

- Thanks to the Linux kernel developers for the `hid-magicmouse` module
- Inspired by various community solutions for Magic Mouse support on Linux

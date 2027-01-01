# fone-bluetooth

**Meta+F** (Windows key + F) moves a Bluetooth headset between the computer and the phone:

- if the headset is on the computer, it disconnects, and the phone can take it;
- otherwise it connects to the computer, sends the sound there and shows a notification.

For Linux with KDE Plasma 6 and PipeWire (written on Ubuntu 26.04). Messages are in Portuguese.

## Install

Pair the headset with the computer first. Run the installer without arguments to list the paired devices, then give it the headset's address and, optionally, a name for the notifications:

```bash
./instalar.sh
./instalar.sh AA:BB:CC:DD:EE:FF "My headset"
```

Log out and back in to activate Meta+F.

Needs `bluetoothctl`, `pactl`, `pw-dump`, `pw-cli`, `notify-send`, `rfkill`, `python3` and `kwriteconfig6`.

The installed script also works from a terminal: `fone-bluetooth` (toggle), `fone-bluetooth pc` and `fone-bluetooth celular` (phone).

## License

[MIT](LICENSE)

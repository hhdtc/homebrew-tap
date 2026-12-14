# hhdtc Homebrew tap

Homebrew formulas for [hhdtc](https://github.com/hhdtc) tools.

## Endfield Tray

```bash
brew tap hhdtc/tap
brew install endfield-tray
endfield-tray --autostart enable
```

Check / disable login autostart:

```bash
endfield-tray --autostart status
endfield-tray --autostart disable
```

Upgrade:

```bash
brew upgrade endfield-tray
```

## LNReaderTUI

```bash
brew install lnreadertui
```

## R3 Code (CachyOS preview, x86-64)

Install a Vulkan driver for your GPU, then run:

```sh
sudo pacman -S --needed python git webkit2gtk-4.1 gst-plugins-base libxkbcommon-x11 vulkan-icd-loader
brew install hhdtc/tap/r3code
r3code
```

The [Linux source and build instructions](https://github.com/hhdtc/r3code/tree/8a25606526c57aa847afbc2a6c9831dca96eb312)
correspond to this preview. The package includes the Rust server and Linux GPUI runtime.
Install your preferred agent CLI separately.

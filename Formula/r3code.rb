class R3code < Formula
  desc "Native GPUI coding agent desktop client for Linux"
  homepage "https://github.com/hhdtc/r3code/tree/9d1d1482789b970d21efbde7afe462fe6d2efd12"
  url "https://raw.githubusercontent.com/hhdtc/r3code/097a4dd6343b521c14cc1f3d7dd139df0404aaee/r3code-linux-x86_64.tar.gz"
  version "0.1.11-linux.1"
  sha256 "9de3143a30bb5c46e1892110d8de80b362e79f91813ac8479c86ae20c1a10609"
  license "AGPL-3.0-only"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    libexec.install Dir["*"]
    (bin/"r3code").write <<~SH
      #!/bin/sh
      exec /usr/bin/python3 -IB "#{libexec}/tools/run_local.py" --linux-bundle "$@"
    SH
  end

  def caveats
    <<~EOS
      This Linux preview needs a Vulkan driver and a graphical session.
      CachyOS system dependencies:
        sudo pacman -S --needed python git webkit2gtk-4.1 gst-plugins-base libxkbcommon-x11 vulkan-icd-loader
      Install your preferred coding agent CLI separately.
    EOS
  end

  test do
    assert_match "--linux-bundle", shell_output("#{bin}/r3code --help")
    assert_path_exists libexec/"ui/bundle.nshc"
    assert_match "0.1.0", shell_output("#{libexec}/server-rs/target/release/t3code --version")
  end
end

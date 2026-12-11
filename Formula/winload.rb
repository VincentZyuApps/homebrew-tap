class Winload < Formula
  desc "Network Load Monitor - nload-like TUI tool for Windows/Linux/macOS"
  homepage "https://github.com/VincentZyuApps/winload"
  license "MIT"
  version "0.2.5-rc.1"

  # Dynamic URL generation per platform
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.5-rc.1/winload-macos-x86_64-v0.2.5-rc.1"
    sha256 "8148a80b6dc2a90c9cedc3a5e85cc644ead42ecf9fa0fdefe62054a7cab345e9"
  elsif OS.mac?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.5-rc.1/winload-macos-aarch64-v0.2.5-rc.1"
    sha256 "4e71c30ee40766ef00aa404c3736a5d5b8b0174c53582d7212e57a17d1cd23d1"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.5-rc.1/winload-linux-x86_64-v0.2.5-rc.1"
    sha256 "9ef6c052f2b01c02fe5fcf3c2af8c2844ae37e1d27b277d1840b9e91b33522b2"
  elsif OS.linux?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.5-rc.1/winload-linux-aarch64-v0.2.5-rc.1"
    sha256 "53825a37e5172144bcfc4697a65fd025961154bdaffbe1f0c9582197a250b357"
  end

  def install
    bin.install Dir["winload-*"].first => "winload"
  end

  test do
    system "#{bin}/winload", "--version"
  end
end

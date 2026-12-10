class Winload < Formula
  desc "Network Load Monitor - nload-like TUI tool for Windows/Linux/macOS"
  homepage "https://github.com/VincentZyuApps/winload"
  license "MIT"
  version "0.2.4-beta.2"

  # Dynamic URL generation per platform
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.4-beta.2/winload-macos-x86_64-v0.2.4-beta.2"
    sha256 "92cec12fef6da73cbafbe95c434f43eb7162b14504279de923e946e41492bb30"
  elsif OS.mac?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.4-beta.2/winload-macos-aarch64-v0.2.4-beta.2"
    sha256 "7f752e54c656c8a51ca4d08b7bf33ce7d6a4b2bd506a958ad2b0d941b503025e"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.4-beta.2/winload-linux-x86_64-v0.2.4-beta.2"
    sha256 "412fe035ceefc87640abe40d0743869a0d20273caf6eb0cff389e65651f88a12"
  elsif OS.linux?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.4-beta.2/winload-linux-aarch64-v0.2.4-beta.2"
    sha256 "40d9841c6c5503e59e1b8119f6d44c65733ed9edd8e98c973625b33ce8ac63bc"
  end

  def install
    bin.install Dir["winload-*"].first => "winload"
  end

  test do
    system "#{bin}/winload", "--version"
  end
end

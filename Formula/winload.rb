class Winload < Formula
  desc "Network Load Monitor - nload-like TUI tool for Windows/Linux/macOS"
  homepage "https://github.com/VincentZyuApps/winload"
  license "MIT"
  version "0.2.4-beta.1"

  # Dynamic URL generation per platform
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.4-beta.1/winload-macos-x86_64-v0.2.4-beta.1"
    sha256 "9a14a2b52d5c84332deb713e72aac97e171153106ef8608bc17bc32ebab58f3b"
  elsif OS.mac?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.4-beta.1/winload-macos-aarch64-v0.2.4-beta.1"
    sha256 "f3aed5a5be54abd35cc739106ad976e10e4b6a5892e6e981faed05d82273728e"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.4-beta.1/winload-linux-x86_64-v0.2.4-beta.1"
    sha256 "be080cbec6a7dcfd8fc0103ed85fc0bd4111fed962fa31ab70cf449b30f8e959"
  elsif OS.linux?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.4-beta.1/winload-linux-aarch64-v0.2.4-beta.1"
    sha256 "abf0f7a65d15a72052ad0945556668082e2cfeeec0b5b0b5cf32c13cbe43537a"
  end

  def install
    bin.install Dir["winload-*"].first => "winload"
  end

  test do
    system "#{bin}/winload", "--version"
  end
end

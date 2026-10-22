class Winload < Formula
  desc "Network Load Monitor - nload-like TUI tool for Windows/Linux/macOS"
  homepage "https://github.com/VincentZyuApps/winload"
  license "MIT"
  version "0.2.3-rc.1"

  # Dynamic URL generation per platform
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.3-rc.1/winload-macos-x86_64-v0.2.3-rc.1"
    sha256 "244153277a8849547cffbabe3bbfae574ad18986c7f172ef83fd1b069beae047"
  elsif OS.mac?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.3-rc.1/winload-macos-aarch64-v0.2.3-rc.1"
    sha256 "e9bc54e469190ac1ddca7194b73ace9b580f72dd49bdca81900cf0f535251bbf"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.3-rc.1/winload-linux-x86_64-v0.2.3-rc.1"
    sha256 "32ca5e92fd2ddbb671aab3ddad9ff5956bcff7ba13a331a5c095643803112eab"
  elsif OS.linux?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.3-rc.1/winload-linux-aarch64-v0.2.3-rc.1"
    sha256 "54827b62067e28361e59f8faca6908b2194189531a23c47b452ce1e4efb6f3a5"
  end

  def install
    bin.install Dir["winload-*"].first => "winload"
  end

  test do
    system "#{bin}/winload", "--version"
  end
end

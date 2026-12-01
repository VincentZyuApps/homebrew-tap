class Winload < Formula
  desc "Network Load Monitor - nload-like TUI tool for Windows/Linux/macOS"
  homepage "https://github.com/VincentZyuApps/winload"
  license "MIT"
  version "0.2.3"

  # Dynamic URL generation per platform
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.3/winload-macos-x86_64-v0.2.3"
    sha256 "f2776bc73abc3bc9a32bce0fef5d92233a0201e327627ee3044a0bff33036587"
  elsif OS.mac?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.3/winload-macos-aarch64-v0.2.3"
    sha256 "c617cbb35972bab9d2ee66917b6eac2a6eb567ebf455cad7f878b0ff1d1fd16e"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.3/winload-linux-x86_64-v0.2.3"
    sha256 "469873fd1bbd93671ba2a45ae57793dda41b80db77f968abf64adc5c066e4a7c"
  elsif OS.linux?
    url "https://github.com/VincentZyuApps/winload/releases/download/v0.2.3/winload-linux-aarch64-v0.2.3"
    sha256 "e9319a699b67795c22e22306fdaf75ce51507563506193061d497aab6d936d37"
  end

  def install
    bin.install Dir["winload-*"].first => "winload"
  end

  test do
    system "#{bin}/winload", "--version"
  end
end

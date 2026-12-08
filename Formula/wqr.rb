class Wqr < Formula
  desc "Generate a QR code for your WiFi network"
  homepage "https://github.com/zain-ahmed0/WiFiQRCodeGenerator"
  version "1.0.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zain-ahmed0/WiFiQRCodeGenerator/releases/download/v1.0.7/wqr-osx-arm64.tar.gz"
      sha256 "396e3808064f45402aa477376d6a03adb8ea4b6b7f2d7e3ec402ae9090de1baa"
    else
      url "https://github.com/zain-ahmed0/WiFiQRCodeGenerator/releases/download/v1.0.7/wqr-osx-x64.tar.gz"
      sha256 "dac39e6d334432dd6e6d476461792fbd84f14290c2891e2f8820aba26c017506"
    end
  end

  on_linux do
    url "https://github.com/zain-ahmed0/WiFiQRCodeGenerator/releases/download/v1.0.7/wqr-linux-x64.tar.gz"
    sha256 "444d2cf6e0c1c7314b72b4fcd6127e5e7923058a54b08b9554aecfe9fe9fe260"
  end  

  def install
    bin.install "wqr"
  end

  test do
    system "#{bin}/wqr", "--help"
  end
end
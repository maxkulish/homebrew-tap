class Gcm < Formula
  desc "AI git commit tool: turns working-tree changes into a signed conventional commit"
  homepage "https://github.com/maxkulish/gcm"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/maxkulish/gcm/releases/download/v0.9.2/gcm-v0.9.2-aarch64-apple-darwin.tar.gz"
    sha256 "66b15db5e97a299989c63dced63cc27d7461990a8e4a93a0194aabc2fb48a677"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/maxkulish/gcm/releases/download/v0.9.2/gcm-v0.9.2-x86_64-apple-darwin.tar.gz"
    sha256 "7cec24867de7681b2379ad9593d59b4a55eaaaedabcf29f14cb93ed8e6deb384"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/maxkulish/gcm/releases/download/v0.9.2/gcm-v0.9.2-aarch64-unknown-linux-musl.tar.gz"
    sha256 "f11edb3b7a8d3bb73dfb84feebe8c3991b7efd7ec7ac7e34b35bbbf076fe6826"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/maxkulish/gcm/releases/download/v0.9.2/gcm-v0.9.2-x86_64-unknown-linux-musl.tar.gz"
    sha256 "4a2e53fd42069e1ea3c39d36442436b59eb6c7b5a99f7a0d72b176b1f2347f8a"
  end

  def install
    bin.install "gcm"
  end

  test do
    system "#{bin}/gcm", "--version"
  end
end

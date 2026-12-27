class Gcm < Formula
  desc "AI git commit tool: turns working-tree changes into a signed conventional commit"
  homepage "https://github.com/maxkulish/gcm"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/maxkulish/gcm/releases/download/v0.9.1/gcm-v0.9.1-aarch64-apple-darwin.tar.gz"
    sha256 "f7b99224ffde15b0f6341306db524668e502139d7336d14f033d7faf7b35d3da"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/maxkulish/gcm/releases/download/v0.9.1/gcm-v0.9.1-x86_64-apple-darwin.tar.gz"
    sha256 "4f0ef3dd462830571a081933cca47c4bca44747a3e3257be8597fcc323778de1"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/maxkulish/gcm/releases/download/v0.9.1/gcm-v0.9.1-aarch64-unknown-linux-musl.tar.gz"
    sha256 "3137a13bc2a248a152c5483e63640f4176b54949a39795482f9c3c0935c31ad8"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/maxkulish/gcm/releases/download/v0.9.1/gcm-v0.9.1-x86_64-unknown-linux-musl.tar.gz"
    sha256 "c45b8523e6773a5528653c63e2870cdd9056a15edd0080f5145d61a307709501"
  end

  def install
    bin.install "gcm"
  end

  test do
    system "#{bin}/gcm", "--version"
  end
end

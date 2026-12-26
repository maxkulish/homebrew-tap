class Gcm < Formula
  desc "AI git commit tool: turns working-tree changes into a signed conventional commit"
  homepage "https://github.com/maxkulish/gcm"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/maxkulish/gcm/releases/download/v0.9.0/gcm-v0.9.0-aarch64-apple-darwin.tar.gz"
    sha256 "9dc85d859f50de5e9f38b5d4888324bee5a94f262c5a5475d537c71432c6dd4c"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/maxkulish/gcm/releases/download/v0.9.0/gcm-v0.9.0-x86_64-apple-darwin.tar.gz"
    sha256 "c59655ecc864d4b3157cca52c7cdbc0812faf4daaee9fbfc2ca171689a22694f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/maxkulish/gcm/releases/download/v0.9.0/gcm-v0.9.0-aarch64-unknown-linux-musl.tar.gz"
    sha256 "55fbe6df8ba99ec19d78d26bccd76626eca37cbb3420488dce783457f271e317"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/maxkulish/gcm/releases/download/v0.9.0/gcm-v0.9.0-x86_64-unknown-linux-musl.tar.gz"
    sha256 "dd8c825ae5bd4f69a439c81e142840d4ae2f57ca867f8256601fa26b627fec74"
  end

  def install
    bin.install "gcm"
  end

  test do
    system "#{bin}/gcm", "--version"
  end
end

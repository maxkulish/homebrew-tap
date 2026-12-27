class Gcm < Formula
  desc "AI git commit tool: turns working-tree changes into a signed conventional commit"
  homepage "https://github.com/maxkulish/gcm"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/maxkulish/gcm/releases/download/v0.10.0/gcm-v0.10.0-aarch64-apple-darwin.tar.gz"
    sha256 "68221268ddf98a1baac0857ef107e68ba387f0c24a229690aceb784161cfe95f"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/maxkulish/gcm/releases/download/v0.10.0/gcm-v0.10.0-x86_64-apple-darwin.tar.gz"
    sha256 "19c9f35428907186708b9ee0fb9d9b83d41ace35f71c523d31699474872abd51"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/maxkulish/gcm/releases/download/v0.10.0/gcm-v0.10.0-aarch64-unknown-linux-musl.tar.gz"
    sha256 "82b90cecf44358904e87671024540cdd00b51e822a8c5aeb82c1debecb48d2a4"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/maxkulish/gcm/releases/download/v0.10.0/gcm-v0.10.0-x86_64-unknown-linux-musl.tar.gz"
    sha256 "d56ad1039ea3eb087c6ac89914ae3c94d86720f22ef90a9167a7b5381153d8e2"
  end

  def install
    bin.install "gcm"
  end

  test do
    system "#{bin}/gcm", "--version"
  end
end

class Lok < Formula
  desc "Declarative multi-LLM orchestration across Claude, Codex, Gemini and Ollama"
  homepage "https://github.com/maxkulish/lok"
  version "20261220.0.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/maxkulish/lok/releases/download/v20261220.0.1/lok-v20261220.0.1-aarch64-apple-darwin.tar.gz"
    sha256 "3c6290a6fd46070e40571be8db255e8b2953f6a93c192a6c393cba9a79941ddc"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/maxkulish/lok/releases/download/v20261220.0.1/lok-v20261220.0.1-x86_64-apple-darwin.tar.gz"
    sha256 "70e69dbd52d1020dd259183f15c88958c5cdbc153cd54c2e36c4405be19bf187"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/maxkulish/lok/releases/download/v20261220.0.1/lok-v20261220.0.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "bb44ee192e3e2a265beebb4e87b80352954652abb6d829e6da94a24592bd4b01"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/maxkulish/lok/releases/download/v20261220.0.1/lok-v20261220.0.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "2235ad7f2d02019e5a9e9336e929acb67616cac7d86ce8281669c3b962e5f9d0"
  end

  def install
    bin.install "lok", "lokomotiv"
  end

  test do
    system bin/"lok", "--version"
  end
end

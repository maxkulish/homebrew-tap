class Lok < Formula
  desc "Declarative multi-LLM orchestration across Claude, Codex, Gemini and Ollama"
  homepage "https://github.com/maxkulish/lok"
  version "20261220.0.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/maxkulish/lok/releases/download/v20261220.0.0/lok-v20261220.0.0-aarch64-apple-darwin.tar.gz"
    sha256 "197ff0738eaaf582aa44800f24dd635bba3c25fb6f2b0ab15cd4ced31ea7c6ce"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/maxkulish/lok/releases/download/v20261220.0.0/lok-v20261220.0.0-x86_64-apple-darwin.tar.gz"
    sha256 "e27f0190ee3c5d9b2ecdc2a238de05f8a8824937f610580828895d39b8e4a52c"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/maxkulish/lok/releases/download/v20261220.0.0/lok-v20261220.0.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "df259557d4bbb80c7381895fa77f4072dff4cfe07e8b36e07a9e6440629f72ea"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/maxkulish/lok/releases/download/v20261220.0.0/lok-v20261220.0.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "6732d9866d9d8a3c958d976428a157998218d6e8302741ea81b404f459656843"
  end

  def install
    bin.install "lok", "lokomotiv"
  end

  test do
    system bin/"lok", "--version"
  end
end

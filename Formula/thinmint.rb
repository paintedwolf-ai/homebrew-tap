class Thinmint < Formula
  desc "Read-only static linter for weak tests"
  homepage "https://github.com/paintedwolf-ai/thinmint"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/paintedwolf-ai/thinmint/releases/download/v#{version}/thinmint-darwin-arm64"
      sha256 "36acc7d56fc13841e934d83eb38261ad72b9928f88df8cabb4efb63c32cb26aa"
    else
      url "https://github.com/paintedwolf-ai/thinmint/releases/download/v#{version}/thinmint-darwin-amd64"
      sha256 "79c06b391200cce79615aed3afe32c434959b2ca66fdf3d13475d2efdad3ad93"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/paintedwolf-ai/thinmint/releases/download/v#{version}/thinmint-linux-arm64"
      sha256 "a8e8fa0130fa9971970dc70d7717e8de572fbd114f607d5107c99109fc7f3495"
    else
      url "https://github.com/paintedwolf-ai/thinmint/releases/download/v#{version}/thinmint-linux-amd64"
      sha256 "48a8ec5d0ede59452a6e4f87c3dcb59b2bfe211e767e68c295b19b9910e7b668"
    end
  end

  def install
    bin.install Dir["thinmint-*"].fetch(0) => "thinmint"
  end

  test do
    assert_includes shell_output("#{bin}/thinmint version").lines.map(&:chomp), "module v#{version}"
  end
end

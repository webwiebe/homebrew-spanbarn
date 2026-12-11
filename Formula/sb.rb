class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.607"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.607.tar.gz"
      sha256 "a916a7cd8ce3b3a941428629bf6cafd41210dcd41d1368d5b25bb637fb4fb35e"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.607.tar.gz"
      sha256 "eac8744a2476e59a0763a683b6aa2517073e6adeb47eb9e0c3aaf74f89f6f618"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

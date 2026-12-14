class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.670"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.670.tar.gz"
      sha256 "c7d524d3cc6b58a131e371678cea25c2c85110f2f9fac9c15c2cb3b6ca6674a7"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.670.tar.gz"
      sha256 "11719d17290e1190a4122a5c2ed8dc9c1ee08ed0bb4b845c20d75b86d2a8eaf5"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.696"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.696.tar.gz"
      sha256 "65df047d5e8413d7c325a2faa544046b58a74d34443e58d856b35fefea8af0d2"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.696.tar.gz"
      sha256 "83fba80c7bf5c7b168f3e1a5cb995470d10c6ad81f89909d7fcaf6569f508a2f"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

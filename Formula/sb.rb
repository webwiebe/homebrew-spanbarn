class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.592"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.592.tar.gz"
      sha256 "fc00112dcd03d39cb1e02d4af37f5fe843b7153b97516de71cb457a690117a48"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.592.tar.gz"
      sha256 "3cc8187e5f8b5a1b34ef49e9e80716e546a1f8a23930f3f83b47ebf6442a2b29"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

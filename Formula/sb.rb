class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.647"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.647.tar.gz"
      sha256 "885d7c69c3a080a618e6b13babd73b683fa5d92d6eaea1384db53ab443e779e2"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.647.tar.gz"
      sha256 "f516b3d2ed2a08e5b8fd409dcfc31b0ee3c37790cb209afac8e6c2f83ce05210"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

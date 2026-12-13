class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.639"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.639.tar.gz"
      sha256 "81bb97a74ba6faa8a0b3ace4abadd4f1845f6a44199dd493307b66370a3ae78e"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.639.tar.gz"
      sha256 "bdca41a918ba4b1bd60410cc777d0ab578f75c9336f559f71a67d880ec3836ae"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

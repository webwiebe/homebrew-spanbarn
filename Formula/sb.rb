class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.604"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.604.tar.gz"
      sha256 "1f3a231cbf912427d6c7bc68b6b747717e2a6ba9dfdfe25cec9fdceb307d5ad6"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.604.tar.gz"
      sha256 "a9a4ea70c7f7f12d4252bff8f5b3d41ecbed9145756c8fcd4b394b22736e487b"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

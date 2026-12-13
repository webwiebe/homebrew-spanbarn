class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.635"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.635.tar.gz"
      sha256 "b4c4cc166628e9eebb383ba370c8664d5bc70d8172f6789c4fb088084ea579a5"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.635.tar.gz"
      sha256 "2437f89e2ed9302dd0bb1632649e426459a42e883562d03915b7685ddb4175ad"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

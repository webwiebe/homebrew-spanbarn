class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.693"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.693.tar.gz"
      sha256 "ffa5af846b6a802f10c74eb2bdddd29eff319b6f8ded2ee4f3e1795f46530ae8"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.693.tar.gz"
      sha256 "08fa2c21ea5a62c474424beb09a87d285ba19641ad2a29efb49000ee5cb26ab0"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

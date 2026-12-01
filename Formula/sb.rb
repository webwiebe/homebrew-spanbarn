class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.593"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.593.tar.gz"
      sha256 "78c91f60283a82d95c2e9887bbe00b1b8643d0a8d9e536563785195e9196e5b0"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.593.tar.gz"
      sha256 "3dbdc2a86e21ff99454decc1485c1262a944728d728fa78a037b403ea5f8fb43"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

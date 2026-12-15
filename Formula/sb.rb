class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.684"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.684.tar.gz"
      sha256 "4184b8da6ca96166cad65559cbb51d0ba0e9c485114bb5921573c643593cc731"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.684.tar.gz"
      sha256 "9b99da2a7c11a769888a6cfa1aab03b95bb07dffb6d01f668fb05bfd596d6865"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

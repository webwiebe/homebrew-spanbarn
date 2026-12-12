class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.608"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.608.tar.gz"
      sha256 "f8e7a7df3b8063f13f0229e8380ea9bb862aac0c36c33e05a6c1f1ad2d2fde8d"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.608.tar.gz"
      sha256 "cdfbdc6eacc1c4525392d9a3c31a18dd59a68518a4b65aa59533c310e9d7f015"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

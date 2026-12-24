class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.707"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.707.tar.gz"
      sha256 "38417cda1b2ba727464d844659b022e9c5a82e393cf1eca9eac7192028a820ab"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.707.tar.gz"
      sha256 "8df2b666707f9fb76a5e5b1e7ef66874c16719e4e0fc56b49c356bfb6ff98d29"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

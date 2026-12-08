class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.605"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.605.tar.gz"
      sha256 "ce762f501273422a327f3eded0e7aea968e20960e1dc9dec60b7c791d0ef9150"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.605.tar.gz"
      sha256 "9bea2fe37c2fe9865576da77ceb88d19a605e8b6c718d8b0d58a8a8fc9994b2d"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

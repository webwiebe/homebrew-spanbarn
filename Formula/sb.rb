class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.718"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.718.tar.gz"
      sha256 "ca2eeebfdb3e2b3ad6da335fe539c404fdba266abf095452c79415e5b2930516"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.718.tar.gz"
      sha256 "7c4306336925bee107395e288379ded95e9842132c1f75d6bfe1dc8cf72c78f5"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

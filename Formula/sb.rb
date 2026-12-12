class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.616"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.616.tar.gz"
      sha256 "93fb334867e46fda1f6093db4bbadc9455fc1b7c2708c11368ed896d241c14a2"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.616.tar.gz"
      sha256 "705f9a887a024222c7c32f298bf9d16bf7982d80840b501d2aca04c802c024cc"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

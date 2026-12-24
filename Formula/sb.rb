class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.706"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.706.tar.gz"
      sha256 "0b2dc9a5ae488707287a617ff588e24da073349254b021ac15e86db60a17907c"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.706.tar.gz"
      sha256 "0dfeac7b7e6325cae3991a1d4f65eb2ba249235a0edc534e700857cfb8a41f1e"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.677"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.677.tar.gz"
      sha256 "5d77c8803c0307216d2f5835914ea4c050d7f7c49156f6515f0fd5a00ff14605"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.677.tar.gz"
      sha256 "40e7d4340090ae4b8b300ac0410f3242f72cb23c2d78195d83d842e06be648db"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

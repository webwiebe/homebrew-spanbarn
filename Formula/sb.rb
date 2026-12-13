class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.620"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.620.tar.gz"
      sha256 "1d1fb6a53ca3cb0c1949565039ac0698498c28c64ad6ab919a6d0413b68ac330"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.620.tar.gz"
      sha256 "e3d11749305e095b7dee2236e5e92402dc4991b747afa07429b15b905fcd64e8"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

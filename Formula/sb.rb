class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.669"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.669.tar.gz"
      sha256 "fd674555887ba567b08b7536827e80ace09082e825eaa4edff47aa303cbbbfa7"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.669.tar.gz"
      sha256 "522b43bd8b625c2d19ecebd809dee5cdc002c68b023afee69bc42a74b2ba05a6"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

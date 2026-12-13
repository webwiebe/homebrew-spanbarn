class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.633"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.633.tar.gz"
      sha256 "766c904847a80da2110e1e6216d4b91b352ba3a28208bfca05bf38846bc162b7"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.633.tar.gz"
      sha256 "0fd695dff9b9bebf763a312444ff5d028feaddc64add61ee70e72ae2e9301445"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

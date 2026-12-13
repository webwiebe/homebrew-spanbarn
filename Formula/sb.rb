class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.622"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.622.tar.gz"
      sha256 "4a35d42ed960fd3fe958f3d477f463114e5874e6720fb6311fc9d251978a7a8d"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.622.tar.gz"
      sha256 "5524724f6ace342ffd253da088ed0b1a853f6b7fa0b19aa845996ad2fab062bd"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

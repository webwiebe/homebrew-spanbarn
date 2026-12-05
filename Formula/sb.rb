class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.600"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.600.tar.gz"
      sha256 "bd281bc2fd61bac0afc26a1d795ca7b406f297d7d0791b5c831c9c58479ddd66"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.600.tar.gz"
      sha256 "d37f0ba242aaa27f872d0c119c3d96044acd93a415e3e028a19733efc0089c98"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

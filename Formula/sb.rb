class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.657"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.657.tar.gz"
      sha256 "4e77a80c70b7bb6998f24f2d42a4317acd20677ef2d1642649fdab70f91cb9d7"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.657.tar.gz"
      sha256 "22763b773570fc3353edb3974faa0713d612b6f19ddc8317ff583464545a09af"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

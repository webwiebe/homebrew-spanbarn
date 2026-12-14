class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.671"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.671.tar.gz"
      sha256 "bcb5d1831c9e4035c50a0e794af83132af0c723a63da67931793fe44622110d0"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.671.tar.gz"
      sha256 "9b50ca8c36b7d2d307f145c131595d17977dcd0b93998c990e03cd3b67f8a0f3"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

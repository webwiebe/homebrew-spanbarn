class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.700"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.700.tar.gz"
      sha256 "38cfec54fffea0512262ce5a5f295a650a091a817fac7a83e6d538c2d018a853"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.700.tar.gz"
      sha256 "b345ea81c3aaeaba5e191ee3af57f042c6f8902ba120962320d5c82818093819"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.668"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.668.tar.gz"
      sha256 "d17cbfdcbc60d1b0229fad4945a2ebdf1fc5b0d5a58efdded93b30e4f8a1fe94"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.668.tar.gz"
      sha256 "c9d86f0308e1cf1bfdacb2c59f3f52a9246b6be15210c9cd27900fb3608c22fd"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

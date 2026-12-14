class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.673"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.673.tar.gz"
      sha256 "b874a250e70bf2adb48988ae3f0aba6b2c7486fa4716d1f25c348df8944910a9"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.673.tar.gz"
      sha256 "1586c0eb0a3687af94da00e194b3d76b084bbeb1a4259cb5d4222d361053c978"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

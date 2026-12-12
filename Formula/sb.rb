class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.610"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.610.tar.gz"
      sha256 "e9891585668c87bba1cb8b78537246f1864cb0ea594ae2d258628d9d0d68f10e"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.610.tar.gz"
      sha256 "ef0ce06c9e8d8708ef65cb34f88c0f90f3120bb7e983260793fb6b62edfcb97c"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

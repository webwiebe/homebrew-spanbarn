class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.664"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.664.tar.gz"
      sha256 "7562512b155ee0f88aa09a25e3979004f80f966d70a216834eb2995af032c159"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.664.tar.gz"
      sha256 "f5062b61ebff381d01b7cbe5adbd3cafcbdb028d42ce780d6a6dc6a0fa486f7d"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

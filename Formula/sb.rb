class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.598"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.598.tar.gz"
      sha256 "c693dc58df2f93902583fa296ed8d20bc879d0f57c165569a25a247030fa6269"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.598.tar.gz"
      sha256 "d40c049353dcf10301be6f092fcb8cc71720ef7e240dd8a4abf4ebe1430b1f44"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

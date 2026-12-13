class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.631"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.631.tar.gz"
      sha256 "66d36d86b7ebd70763b806ed2d6b0e3663c85862aeb8bbb258e02fbef9af5233"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.631.tar.gz"
      sha256 "a833798db5fd12f903f7c033b3f88435c0e7ecda5b00edff24ca0f9c41c4ccc7"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

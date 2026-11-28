class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.583"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.583.tar.gz"
      sha256 "61c493a05f28a1e5a4b44d0b37171de30a5e98b052bd9136c212007b8d5a2615"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.583.tar.gz"
      sha256 "f40d5231da5bb1b716fed4ef5da7dd7ca59f7aa3491a6f3d44da1f98411c5b73"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

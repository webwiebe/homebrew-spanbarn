class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.698"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.698.tar.gz"
      sha256 "815bbfc9a30775d63f24384e174f3264bd88a1fc8fcf7f378312bf78f3577371"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.698.tar.gz"
      sha256 "72bd748f16dc8b892d88dc7e71fbc7e9315ba9ef6bb0e11b5fbc82cab4df8ac7"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

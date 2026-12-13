class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.621"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.621.tar.gz"
      sha256 "7f90eaa1a9cffcfd0d8cc35ffbcacc3aadb2fff78f8c1c670c50a9bcfeade333"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.621.tar.gz"
      sha256 "d20d8c9005f360ae68db29abdcb7f26c23e2bc185220ebf40e1526ca7f15822c"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

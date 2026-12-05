class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.601"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.601.tar.gz"
      sha256 "7656e17ea23b5e7762d1d5ee1fb4c228ae63afd92d16649b2276bbe0d0477e4d"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.601.tar.gz"
      sha256 "6b44b024bad7c9c93a9d5a26b51fb3ed60c6d7295a295d88a7bc70e9e9738459"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

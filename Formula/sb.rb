class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.645"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.645.tar.gz"
      sha256 "8784e26c84c95264d8877c2105fed3cd6a9f7128c5936b7f82af6cf90010c88a"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.645.tar.gz"
      sha256 "6432d153f7b7d3fcad26a78b916d4eea6440bd4c6844b05a2510aa480c94b7f8"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

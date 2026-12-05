class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.597"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.597.tar.gz"
      sha256 "3a030ac1ba3e03e0f579ba3768eed0ac1058ef4ef89cbf7aa22ba8f6fb6d04e7"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.597.tar.gz"
      sha256 "def9d3e69058bc6c660a3df3c114d60130013b1a8db496d2c3a4fb22dba9b2b7"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

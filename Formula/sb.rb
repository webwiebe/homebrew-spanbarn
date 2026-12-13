class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.625"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.625.tar.gz"
      sha256 "4438b9f126d804d58c924e0fd1ecbd6b90770315ceae9353294a4b5990c0b466"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.625.tar.gz"
      sha256 "76c18f249714c03b3c032d5e2ced21c4a879fd6efed57d7b746a5860b2059732"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

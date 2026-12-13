class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.624"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.624.tar.gz"
      sha256 "a7a805af8c6a181ee05453290daa791d2b9f5148cba9ad4d7740e696f368f312"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.624.tar.gz"
      sha256 "f03e98a99a69990a004f42e2e4bfc438649c3454ecdee46e359d7ff9f6c273f8"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

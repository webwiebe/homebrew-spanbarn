class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.602"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.602.tar.gz"
      sha256 "402a7e3980999a1f8c232cea5e2fb98ab83a0ff4d6361477dbbf83c2e3628753"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.602.tar.gz"
      sha256 "6037fd08c71f49ead73659910036c5104dc50b425740ccb158d770c25ab133d2"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

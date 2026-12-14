class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.665"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.665.tar.gz"
      sha256 "44672c1aa4a16828a2dd7c6a1fc9c91c9ec2534ca135cba22249ce06258a4f59"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.665.tar.gz"
      sha256 "b31f1d1684b632af51de7e611c512f76bb87cf0310406adb2d14aab216314110"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.648"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.648.tar.gz"
      sha256 "a556d03b3e777db8ceba9d412241958f3a5f1ebf302e94237ce86df151cb6816"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.648.tar.gz"
      sha256 "1d815a92fb426a472f3b0690234d62c081ab21027c692cd15fc3cd2b9e07aaf7"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

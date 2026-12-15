class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.686"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.686.tar.gz"
      sha256 "1e568b1c0128790572111e784efa3f5dbf904aac5d6b4973a51aad3a5598b95e"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.686.tar.gz"
      sha256 "ad6d5e3dfdeb1887d70ea16e256dcce9158621d66cce6f9b372f9a3cf9260c34"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.638"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.638.tar.gz"
      sha256 "4b391bb4b93af6955c7186b4e3d48581531bbda2da8a1dcadb1c68cc2775ff27"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.638.tar.gz"
      sha256 "3fddc33b19b519e458bb6f5c1f584b880f9739866144d2f790bf1ce9967ad26f"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

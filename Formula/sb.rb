class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.695"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.695.tar.gz"
      sha256 "3cbba277c8a2fafeb364c2ab9d533adb9e5b28140216c4af53aedfc15565d9d4"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.695.tar.gz"
      sha256 "89ea19710ae946a0b74dbb411fcc63cd2f1ed92705355eff49fecf69ba344a50"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

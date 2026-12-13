class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.626"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.626.tar.gz"
      sha256 "2f2ebcc0ccc4715f41e58155b30187ef6860f443b9c191f5b1fb0c976c9a2f14"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.626.tar.gz"
      sha256 "eb2ae5943426768c3663f027261b12e1f79e5bbe51874d8616fe3af095220be4"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

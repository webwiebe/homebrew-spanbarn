class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.646"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.646.tar.gz"
      sha256 "6c94b1ae921731144deae3246409c33364f222ab0966d938b962831a93d9b930"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.646.tar.gz"
      sha256 "2dd57defeadcb499d101aca216a0bc1cd3b3508e9864f2c8aa7e77644b3887e1"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

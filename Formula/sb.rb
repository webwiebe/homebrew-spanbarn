class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.611"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.611.tar.gz"
      sha256 "98b7744db91b3f1d99699b674bc62ff83408b9cef96454b0062d2227d153ee34"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.611.tar.gz"
      sha256 "08ad0c08592654e4f5fc3aef66c4aa32a9e967ccb7540f9d6c67b936f826adbd"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

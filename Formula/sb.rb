class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.656"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.656.tar.gz"
      sha256 "ec785480f60c091f3256987657d1f8ea4189f164be7c0ae05bb36b9e5bbd8ef8"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.656.tar.gz"
      sha256 "82ae39f7986ac9953eb569e91ef0bdc093a7f3622ee31a2a2f1d739e03dca2fc"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

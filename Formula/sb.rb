class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.704"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.704.tar.gz"
      sha256 "728dfe6e005d665c7e39427c5193e76f1b6a5e78a4782faf0b656c98dea1ed3f"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.704.tar.gz"
      sha256 "d5bd3b72b91dc0e18d55bb85727cb41698045680ad8828981df96598aa26a8fa"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

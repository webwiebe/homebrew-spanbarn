class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.632"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.632.tar.gz"
      sha256 "b6675347f1b3f98a3155c10ae7ecdbe6ba8b03999b085f78cedf438e97543583"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.632.tar.gz"
      sha256 "394e13a9244fa4d344ddc289d07a1f0b64f3b5b81ac6b2a40f41a749a8d01fd0"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

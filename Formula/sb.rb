class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.681"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.681.tar.gz"
      sha256 "b751b15edee761c5bb2ed318c6d537b68a1b3520c75a587e23202c86325942b4"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.681.tar.gz"
      sha256 "e693aa0d6b0cfdfa84564271156d51c0e535bbc538b7a9563ad29f3c15a5e696"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

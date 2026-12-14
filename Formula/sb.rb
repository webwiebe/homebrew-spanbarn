class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.672"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.672.tar.gz"
      sha256 "8a0ad49bc01091302eaf29ff8970081f87366d6bc568383a6830599a1fc7239d"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.672.tar.gz"
      sha256 "ee975ceac787721a2b9c779350cdeaa59e7de72f2e8416eb15cecafa75e6f42e"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

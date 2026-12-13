class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.637"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.637.tar.gz"
      sha256 "29b6469969b603fc5f3eb16248f4e225440615f1c25d32125063676a29b26d1c"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.637.tar.gz"
      sha256 "b322c5f46950e3f120ccc1fa21d0f7d5fcce102ee21074e72bafe9a6c5e8370b"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end

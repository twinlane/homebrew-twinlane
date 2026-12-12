class Twinlane < Formula
  desc "Clean macOS and Linux build lanes on your own Apple-silicon hardware"
  homepage "https://twinlane.dev"
  url "https://github.com/twinlane/homebrew-twinlane/releases/download/v0.1.1/twinlane-0.1.1-arm64.zip"
  sha256 "39169c34d3ea828a7163f51eb04093832e02e4110f55030d28f38d525362128b"
  version "0.1.1"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "twinlaned", "twinlane"
  end

  def caveats
    <<~EOS
      Connect this host to your dashboard:
        twinlaned connect
    EOS
  end

  test do
    assert_match "usage: twinlaned", shell_output("#{bin}/twinlaned 2>&1", 2)
  end
end

class Twinlane < Formula
  desc "Clean macOS and Linux build lanes on your own Apple-silicon hardware"
  homepage "https://twinlane.dev"
  url "https://github.com/twinlane/homebrew-twinlane/releases/download/v0.1.0/twinlane-0.1.0-arm64.zip"
  sha256 "61f2880d56d66869e4eee98eea6d7ad2ebfd911408805f7e753f4b77a42979fd"
  version "0.1.0"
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

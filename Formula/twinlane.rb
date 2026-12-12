class Twinlane < Formula
  desc "Clean macOS and Linux build lanes on your own Apple-silicon hardware"
  homepage "https://twinlane.dev"
  version "0.1.4"
  url "https://github.com/twinlane/homebrew-twinlane/releases/download/v0.1.4/twinlane-0.1.4-arm64.zip"
  sha256 "97b91859512d022b7ef2c0ec6eacac595ff5a980b9c35fb96d08318c29dd6b25"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "twinlaned", "twinlane"
    prefix.install "Twinlane.app" # menu bar icon
  end

  def caveats
    <<~EOS
      Connect this host to your dashboard:
        twinlaned connect
      Show the menu bar icon:
        open #{opt_prefix}/Twinlane.app
      Full setup: https://twinlane.dev (docs/install.md in the repository)
    EOS
  end

  test do
    assert_match "usage: twinlaned", shell_output("#{bin}/twinlaned 2>&1", 2)
  end
end

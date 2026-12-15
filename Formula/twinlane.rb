class Twinlane < Formula
  desc "Clean macOS and Linux build lanes on your own Apple-silicon hardware"
  homepage "https://twinlane.dev"
  version "0.2.5"
  url "https://github.com/twinlane/homebrew-twinlane/releases/download/v0.2.5/twinlane-0.2.5-arm64.zip"
  sha256 "b13e4c37abb5a7042da9d02a077bdebb84bbea4c1a0c38f202615b89651922f8"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "twinlaned", "twinlane"
    prefix.install "Twinlane.app" # menu bar icon
    pkgshare.install Dir["share/twinlane/*"] # guest agent and provisioning files for twinlaned image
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

class Twinlane < Formula
  desc "Clean macOS and Linux build lanes on your own Apple-silicon hardware"
  homepage "https://twinlane.dev"
  version "0.2.4"
  url "https://github.com/twinlane/homebrew-twinlane/releases/download/v0.2.4/twinlane-0.2.4-arm64.zip"
  sha256 "9f5998f1cb617e2f919148f278ee85865f4a3173b089e46dc8c8cc87d919f868"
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

# Homebrew formula template. Release builds are signed and notarized by scripts/release.sh.
# Published copy: github.com/twinlane/homebrew-twinlane (Formula/twinlane.rb), release zips in its Releases.
class Twinlane < Formula
  desc "Clean macOS and Linux build lanes on your own Apple-silicon hardware"
  homepage "https://twinlane.dev"
  version "0.2.10"
  url "https://github.com/twinlane/homebrew-twinlane/releases/download/v0.2.10/twinlane-0.2.10-arm64.zip"
  sha256 "0711e01c3e2fc0b07ff30e72d03ab4c64d0029ed68b998c573534868ed5a1074"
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

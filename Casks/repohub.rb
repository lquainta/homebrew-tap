cask "repohub" do
  version "0.4.1"
  sha256 "52908b9d57a9c70fe6aa15febed4ea55e93d63ccc886ee36f387fa53e8662b75"

  url "https://github.com/lquainta/RepoHub/releases/download/v#{version}/RepoHub-#{version}.dmg"
  name "RepoHub"
  desc "Dashboard for local Git repositories, pull requests and CI"
  homepage "https://github.com/lquainta/RepoHub"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "RepoHub.app"

  uninstall quit: "com.lquainta.RepoHub"

  zap script: {
        executable:   "/usr/bin/security",
        args:         ["delete-generic-password", "-s", "com.lquainta.RepoHub", "-a", "session"],
        must_succeed: false,
      },
      trash:  [
        "~/Library/Application Support/RepoHub",
        "~/Library/Preferences/com.lquainta.RepoHub.plist",
        "~/Library/Saved Application State/com.lquainta.RepoHub.savedState",
      ]

  caveats <<~EOS
    RepoHub is signed ad hoc and not notarized by Apple, so macOS blocks
    the first launch. Allow it once in System Settings → Privacy & Security
    → Open Anyway, or run:
      xattr -dr com.apple.quarantine #{appdir}/RepoHub.app
  EOS
end

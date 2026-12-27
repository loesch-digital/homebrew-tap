cask "octorunner" do
  version "0.13.9"
  sha256 "ebd963166f23cae7f95dd2cc794430e1adda2a99d46cb222a3564aa3064aad29"

  url "https://github.com/loesch-digital/octorunner/releases/download/v#{version}/OctoRunner-#{version}-arm64.zip"
  name "OctoRunner"
  desc "Native macOS manager for self-hosted GitHub Actions runners"
  homepage "https://github.com/loesch-digital/octorunner"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "OctoRunner.app"

  uninstall quit: "io.octorunner.macos"

  zap launchctl: "io.octorunner.agent.*",
      trash:     [
        "~/Library/Application Support/io.octorunner.macos",
        "~/Library/Application Support/io.octorunner.macos-update",
        "~/Library/Caches/io.octorunner.macos",
        "~/Library/LaunchAgents/io.octorunner.agent.*.plist",
        "~/Library/OctoRunnerWorkspaces",
        "~/Library/Preferences/io.octorunner.macos.plist",
      ]

  caveats <<~EOS
    Background runners keep running and stay registered with GitHub after you
    uninstall OctoRunner. Remove your runners and sign out in the app first:
      https://github.com/loesch-digital/octorunner#uninstall

    Uninstalling with --zap stops all background runners, also during a running job.
    It moves OctoRunner's settings, history, runners and their work folders to the
    Trash. Registrations on GitHub and tokens in the Keychain stay.
  EOS
end

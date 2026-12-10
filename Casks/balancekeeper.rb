cask "balancekeeper" do
  version "1.0.4"
  sha256 "4684fe9742688fe2790233f93b363b666466136db2ec23aca6e6f5430e957a57"

  url "https://github.com/fratayaydn/balancekeeper/releases/download/v#{version}/BalanceKeeper-#{version}.dmg"
  name "BalanceKeeper"
  desc "Keeps the left/right audio balance from drifting"
  homepage "https://github.com/fratayaydn/balancekeeper"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "BalanceKeeper.app"

  # The background agent restarts itself when the app is replaced, so upgrades only quit the settings window.
  uninstall quit: "io.github.fratayaydn.balancekeeper"

  zap launchctl: [
        "io.github.fratayaydn.balancekeeper.agent",
        "io.github.fratayaydn.balancekeeper.updater",
      ],
      trash:     "~/Library/Preferences/io.github.fratayaydn.balancekeeper.plist"
end

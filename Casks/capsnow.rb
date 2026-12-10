cask "capsnow" do
  version "1.0.3"
  sha256 "f612c2cbe932738bcbd034d22571193bac4e27c39f77e682bcea7cbf10605ef4"

  url "https://github.com/fratayaydn/capsnow/releases/download/v#{version}/CapsNow-#{version}.dmg"
  name "CapsNow"
  desc "Turns off the Caps Lock delay"
  homepage "https://github.com/fratayaydn/capsnow"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "CapsNow.app"

  # Upgrades also run this, so it only quits the settings window: the setting must survive an upgrade.
  uninstall quit: "io.github.fratayaydn.capsnow"

  zap launchctl: "io.github.fratayaydn.capsnow.agent",
      trash:     "~/Library/Preferences/io.github.fratayaydn.capsnow.plist"
end

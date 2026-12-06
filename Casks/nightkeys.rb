cask "nightkeys" do
  version "1.0.6"
  sha256 "c4822732c2068cf08ea82da321e2c5b6e85ef9b73716a426aa5bba1503643e39"

  url "https://github.com/fratayaydn/nightkeys/releases/download/v#{version}/NightKeys-#{version}.dmg"
  name "NightKeys"
  desc "Lights the keyboard backlight only when typing on the built-in keyboard"
  homepage "https://github.com/fratayaydn/nightkeys"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "NightKeys.app"

  # The background agent restarts itself when the app is replaced, so upgrades only quit the settings window.
  uninstall quit: "io.github.fratayaydn.nightkeys"

  zap launchctl: [
        "io.github.fratayaydn.nightkeys.agent",
        "io.github.fratayaydn.nightkeys.updater",
      ],
      trash:     "~/Library/Preferences/io.github.fratayaydn.nightkeys.plist"
end

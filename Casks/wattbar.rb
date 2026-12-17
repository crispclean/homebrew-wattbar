cask "wattbar" do
  version "2.10.0"
  sha256 "a789f89e27f8227d10e5d0b7824d4f50604ac9fde21ea8cfcb34aac28fb43aba"

  url "https://github.com/crispclean/wattbar/releases/download/v#{version}/WattBar-#{version}.zip"
  name "WattBar"
  desc "Solar, grid and battery power from devices on your network, in the menu bar"
  homepage "https://github.com/crispclean/wattbar"

  depends_on macos: :sonoma

  app "WattBar.app"
  binary "#{appdir}/WattBar.app/Contents/Helpers/wattbar"

  uninstall launchctl: "local.wattbar.logger",
            quit:      "io.github.crispclean.wattbar"

  zap trash: [
    "~/.config/wattbar",
    "~/.local/share/wattbar",
    "~/Library/LaunchAgents/local.wattbar.logger.plist",
    "~/Library/Preferences/io.github.crispclean.wattbar.plist",
  ]

  caveats <<~EOS
    WattBar is not notarized by Apple. The first time you open it, macOS says it
    can't verify the app: click Done, then open System Settings → Privacy & Security
    and click Open Anyway next to WattBar.
  EOS
end

cask "isoboard" do
  version "1.3.0"
  sha256 "c98bf563898443be2e2640667bfb65815ccaa1dfe16a9f262cd81cb795e7b7b8"

  url "https://github.com/carlesonielfa/isoboard-app/releases/download/v#{version}/isoboard_#{version}_aarch64.dmg",
      verified: "github.com/carlesonielfa/isoboard-app/"
  name "isoboard"
  desc "Capture anything on your screen and paste it as rich text, tables and images"
  homepage "https://isoboard.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The in-app updater installs new versions, so `brew upgrade` skips this cask
  # unless run with --greedy.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "isoboard.app"

  # The "open at login" setting writes this LaunchAgent; it would point at a
  # missing app once the app is removed.
  uninstall launchctl: "isoboard",
            quit:      "app.isoboard"

  zap trash: [
    "~/Library/Application Support/app.isoboard",
    "~/Library/Caches/app.isoboard",
    "~/Library/Caches/isoboard",
    "~/Library/Preferences/isoboard.plist",
    "~/Library/WebKit/app.isoboard",
    "~/Library/WebKit/isoboard",
  ]
end

cask "isoboard" do
  version "1.2.1"
  sha256 "27d85c18bd9681c8332059ff8c2560b4380a13d87083f6d71a70bbed636f9ea9"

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

cask "comet-mail" do
  version "0.1.0"
  sha256 "755a66587f3fef9babbb78c084c9370a2588a2f080b9bbf776a9e937b30e492a"

  url "https://github.com/kugie-app/comet/releases/download/v#{version}/Comet_#{version}_universal.dmg"
  name "Comet"
  desc "Keyboard-first Gmail client: people first, everything else in stacks"
  homepage "https://kugie.app/tools/comet"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Comet.app"

  zap trash: [
    "~/Library/Application Support/app.kugie.comet",
    "~/Library/Caches/app.kugie.comet",
    "~/Library/Preferences/app.kugie.comet.plist",
    "~/Library/Saved Application State/app.kugie.comet.savedState",
    "~/Library/WebKit/app.kugie.comet",
  ]
end

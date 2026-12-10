cask "comet-mail" do
  version "0.1.1"
  sha256 "16ed6070dd108962ef4a54335746e6eded3adde417548b6860eb744d8349d8af"

  url "https://github.com/kugie-app/comet/releases/download/v#{version}/Comet_#{version}_universal.dmg"
  name "Comet"
  desc "Keyboard-first Gmail client: people first, everything else in stacks"
  homepage "https://kugie.app/tools/comet"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Comet.app"

  zap trash: [
    "~/Library/Application Support/app.kugie.comet",
    "~/Library/Caches/app.kugie.comet",
    "~/Library/Preferences/app.kugie.comet.plist",
    "~/Library/Saved Application State/app.kugie.comet.savedState",
    "~/Library/WebKit/app.kugie.comet",
  ]
end

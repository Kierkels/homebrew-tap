cask "bonk" do
  version "1.16"
  sha256 "bc7c4c9ccc62954b6fba5cd82bea25938a6d5ea95e912a15edc0c312b31b4007"

  url "https://github.com/Kierkels/bonk/releases/download/v#{version}/Bonk-#{version}.dmg"
  name "Bonk"
  desc "Menu bar app with full-screen meeting alerts and one-click join"
  homepage "https://bonk.kierkels.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Bonk.app"

  caveats <<~EOS
    Bonk is signed with a self-signed certificate (not notarized). If macOS
    blocks the first launch, right-click Bonk.app and choose "Open", or allow
    it under System Settings → Privacy & Security.
  EOS

  zap trash: [
    "~/Library/Preferences/nl.roland.bonk.plist",
  ]
end

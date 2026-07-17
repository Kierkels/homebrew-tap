cask "bonk" do
  version "1.18"
  sha256 "e74bdd17b2969993d0041bf3e389fe7e13b6b6c44f8d7f37b520d3982df55b99"

  url "https://github.com/Kierkels/bonk/releases/download/v#{version}/Bonk-#{version}.dmg"
  name "Bonk"
  desc "Menu bar app with full-screen meeting alerts and one-click join"
  homepage "https://bonk.kierkels.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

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

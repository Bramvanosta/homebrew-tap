cask "retouche@beta" do
  version "0.1.0-rc.9"
  sha256 "debea0d22e5650a8e79c5b5eec9f3180ec18555e4e4f7204c231258ae24e8c79"

  url "https://github.com/Bramvanosta/retouche/releases/download/v#{version}/Retouche-#{version}.dmg"
  name "Retouche"
  desc "Capture a window, file a remark and fix it with Claude Code"
  homepage "https://github.com/Bramvanosta/retouche"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[0-9A-Za-z.-]+)?)$/i)
    strategy :github_releases
  end

  auto_updates true
  conflicts_with cask: "retouche"
  depends_on macos: ">= :sequoia"

  app "Retouche.app"

  zap trash: [
    "~/Library/Caches/app.retouche.Retouche",
    "~/Library/HTTPStorages/app.retouche.Retouche",
    "~/Library/Preferences/app.retouche.Retouche.plist",
  ]
end

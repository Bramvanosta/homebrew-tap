cask "retouche@beta" do
  version "0.1.0-rc.6"
  sha256 "e0d9a2c4888694c24b91eb28a5318cfe61319ddf3e6d49fe4ae6fe9a8b4162c0"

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

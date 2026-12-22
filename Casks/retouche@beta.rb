cask "retouche@beta" do
  version "0.1.0-rc.8"
  sha256 "ee607ab6a4ff3c54e69afe2ebd42cd49f2472e23e2bb5917e90785edb6c299c0"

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

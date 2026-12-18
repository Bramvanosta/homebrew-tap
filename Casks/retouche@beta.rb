cask "retouche@beta" do
  version "0.1.0-rc.2"
  sha256 "aadb8592358f3a1f497d677494d1d048061952cbfce527c191b25cc4aaa22daa"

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

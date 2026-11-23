cask "retake@beta" do
  version "0.4.0"
  sha256 "75890bd79b64282831d07112c3aa35616dae86e793eb1f436bfd6657ba3d66d7"

  url "https://github.com/Bramvanosta/Retake/releases/download/v#{version}/Retake_#{version}_aarch64.dmg"
  name "Retake"
  desc "Product videos of a web app from a written scenario, with an MCP server for agents"
  homepage "https://retake.bramvanosta.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[0-9A-Za-z.-]+)?)$/i)
    strategy :github_releases
  end

  auto_updates true
  conflicts_with cask: "retake"
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Retake.app"
  binary "#{appdir}/Retake.app/Contents/Resources/bin/retake"

  zap trash: [
    "~/Library/Caches/local.retake.desktop",
    "~/Library/Preferences/local.retake.desktop.plist",
    "~/Library/Saved Application State/local.retake.desktop.savedState",
    "~/Library/WebKit/local.retake.desktop",
  ]
end

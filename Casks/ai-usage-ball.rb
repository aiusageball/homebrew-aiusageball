cask "ai-usage-ball" do
  version "0.3.12"
  sha256 "dcc786fc304ee236dcfe34c6d3013de819cba1502b347b7e2bac87b9b0d8fb00"

  url "https://github.com/aiusageball/ai-usage-ball/releases/download/v#{version}/AI-Usage-Ball.dmg",
      verified: "github.com/aiusageball/ai-usage-ball/"
  name "AI Usage Ball"
  desc "Liquid orbs for leftover Claude, Codex, and Antigravity quota"
  homepage "https://aiusageball.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey
  depends_on arch: :arm64

  app "AI Usage Ball.app"

  zap trash: [
    "~/Library/Application Support/com.aiusageball.desktop",
    "~/Library/Caches/com.aiusageball.desktop",
    "~/Library/Preferences/com.aiusageball.desktop.plist",
    "~/Library/WebKit/com.aiusageball.desktop",
  ]
end

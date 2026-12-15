cask "qccg" do
  arch arm: "arm64", intel: "amd64"

  version "0.7.2"
  sha256 arm:   "34f9fc9f2c6f966879d274b6860c2a37ea0dfe4409096f03afa51a77b95c10ab",
         intel: "3f05e60404cf6bca75d62c70df447bbd5b67a220776b9810d02a7bb73ca83c74"

  url "https://github.com/wangtufly/QCCG/releases/download/v#{version}/QCCG-v#{version}-darwin-#{arch}.dmg"
  name "QCCG"
  desc "Qoder Claude Codex Gemini Gateway"
  homepage "https://github.com/wangtufly/QCCG"

  depends_on macos: ">= :monterey"

  app "qccg.app", target: "QCCG.app"

  zap trash: [
    "~/Library/Application Support/QCCG",
    "~/Library/Preferences/com.qccg.app.plist",
  ]
end

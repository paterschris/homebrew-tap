cask "lathe" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.32.0"
  sha256 arm:   "574628e17f5e4adb4921233a128a98a993b5a774ea0d09562cb035fd5e1888e0",
         intel: "91cfa9dc8cc8801576a42a5e74a7293652f945f8ce4c8dd5af5ed7243a0db6ff"

  url "https://github.com/paterschris/lathe/releases/download/v#{version}/Lathe-#{version}-#{arch}-macos.zip"
  name "Lathe"
  desc "Customized code editor forked from Zed with enhanced terminal integration and theme customization"
  homepage "https://github.com/paterschris/lathe"

  app "Lathe.app"

  zap trash: [
    "~/.config/lathe",
    "~/Library/Application Support/Lathe",
    "~/Library/Caches/Lathe",
    "~/Library/Logs/Lathe",
    "~/Library/Preferences/dev.lathe.lathe.plist",
  ]
end

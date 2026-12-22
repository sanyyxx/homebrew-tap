cask "shotty" do
  version "1.1.4"
  sha256 "dc609619bf16a22cb4a3d3d18695f9e77e8b9f49e3c642bee2f925c4b31d5d21"

  url "https://github.com/sanyyxx/Shotty/releases/download/v#{version}/Shotty-#{version}.dmg"
  name "Shotty"
  desc "Free screenshot and screen recording app"
  homepage "https://sanyyxx.github.io/Shotty/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Shotty.app"

  zap trash: [
    "~/Library/Application Support/Shotty",
    "~/Library/Logs/Shotty.log",
    "~/Library/Preferences/io.github.sanyyxx.Shotty.plist",
  ]

  caveats <<~EOS
    Shotty is not notarized by Apple yet. If macOS refuses to open it,
    click "Open Anyway" in System Settings → Privacy & Security, or run:
      xattr -dr com.apple.quarantine #{appdir}/Shotty.app

    Then allow Shotty in System Settings → Privacy & Security →
    Screen & System Audio Recording and relaunch it.
  EOS
end

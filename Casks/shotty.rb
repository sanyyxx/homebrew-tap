cask "shotty" do
  version "1.1.3"
  sha256 "82e0c75247bd912f26c85f06a10086e438a3b6dbc5ed038c6df1c4698e35b0fd"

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

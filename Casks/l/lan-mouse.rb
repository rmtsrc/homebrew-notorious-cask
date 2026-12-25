cask "lan-mouse" do
  version "0.12.0"
  sha256 "648f819c822daf5f6622d54830dd3cbb1f42cd8d7f281d982b5d852ce6fff531"

  url "https://github.com/feschber/lan-mouse/releases/download/v#{version}/lan-mouse-macos-arm64.zip"
  name "Lan Mouse"
  desc "Mouse & keyboard sharing via LAN"
  homepage "https://github.com/feschber/lan-mouse"

  livecheck do
    url :homepage
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/)
  end

  depends_on :macos

  app "Lan Mouse.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{appdir}}/Lan Mouse.app"]
  end

  zap trash: [
    "~/.config/lan-mouse",
    "~/Library/Preferences/de.feschber.LanMouse.plist",
  ]

  caveats do
    <<~EOS
      This cask will remove the quarantine attribute from the installed application by running:
        xattr -r -d com.apple.quarantine "#{appdir}/Lan Mouse.app"
    EOS
  end
end

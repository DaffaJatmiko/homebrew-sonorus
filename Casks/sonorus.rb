cask "sonorus" do
  version "1.0.0"
  sha256 "5410c84f65233bda3f8c178670c5b8541fe80624127dd123c458fb2b03a3fe9e"

  url "https://github.com/DaffaJatmiko/sonorus/releases/download/v#{version}/Sonorus.zip"
  name "Sonorus"
  desc "Synced lyrics for Spotify and Apple Music"
  homepage "https://github.com/DaffaJatmiko/sonorus"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Sonorus.app"

  zap trash: [
    "~/Library/Application Support/Sonorus",
    "~/Library/Preferences/local.sonorus.app.plist",
  ]

  caveats <<~EOS
    Sonorus isn't signed by Apple, so macOS blocks it the first time you open it.
    Go to System Settings → Privacy & Security, scroll down and click Open Anyway.
    You only do this once.
  EOS
end

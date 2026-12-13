cask "wefty" do
  version "0.3.0-beta"
  sha256 "af485240542df8a5735a432fc481c62ff9f46fe9c3f46343fa4520f6cf563b14"

  url "https://github.com/CodeStrate/Wefty/releases/download/v#{version}/Wefty-#{version}-arm64.dmg"
  name "Wefty"
  desc "Library of coding agents' sessions and memories, with handoffs between agents"
  homepage "https://codestrate.github.io/wefty-site/"

  # Keep the pre-release part ("-beta") so 0.2.2-beta isn't read as 0.2.2.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[a-z]+(?:\.\d+)?)?)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Wefty.app"

  zap trash: [
    "~/Library/Application Support/Wefty",
    "~/Library/Logs/Wefty",
    "~/Library/Preferences/app.wefty.desktop.plist",
    "~/Library/Saved Application State/app.wefty.desktop.savedState",
  ]

  caveats <<~EOS
    Wefty isn't notarized yet. The first time you open it, macOS asks you to confirm:
    open it once, then go to System Settings > Privacy & Security and click Open Anyway.
  EOS
end

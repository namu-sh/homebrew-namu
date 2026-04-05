cask "namu" do
  version "0.1.0"
  sha256 "PLACEHOLDER"

  url "https://github.com/namu-sh/namu/releases/download/v#{version}/namu-macos.dmg"
  name "Namu"
  desc "Native macOS terminal multiplexer for the agent era"
  homepage "https://namu-sh.github.io/namu/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Namu.app"
  binary "#{appdir}/Namu.app/Contents/Resources/bin/namu"

  zap trash: [
    "~/Library/Application Support/Namu",
    "~/Library/Caches/Namu",
    "~/Library/Preferences/xyz.omlabs.namu.plist",
  ]
end

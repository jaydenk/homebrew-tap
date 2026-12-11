cask "mdpreview-app" do
  version "0.2.0"
  sha256 "d0f10943650eb521d2262b5176b3b0cfce54381015d4435de9da569b14397e53"

  url "https://github.com/jaydenk/mdPreview/releases/download/v#{version}/mdPreview-#{version}.dmg"
  name "mdPreview"
  desc "Markdown viewer with tickable checklists"
  homepage "https://github.com/jaydenk/mdPreview"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "mdPreview.app"

  zap trash: [
    "~/Library/Application Support/mdPreview",
    "~/Library/Caches/io.github.jaydenk.mdPreview",
    "~/Library/Preferences/io.github.jaydenk.mdPreview.plist",
    "~/Library/Saved Application State/io.github.jaydenk.mdPreview.savedState",
  ]
end

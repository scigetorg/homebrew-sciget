cask "scigetapp" do
  arch arm: "arm64", intel: "x64"

  version "2.3.6"
  sha256 arm:   "732ab045242b185eeaa75c81137e458fa6f05a7dd53aaae63b373f821b436e98",
         intel: "212793d2508c4921fdee19807d5bd24ec1114209d46d40a75631b7a224f6a442"

  url "https://github.com/scigetorg/neurodesk-app/releases/download/v#{version}/ScigetApp-Setup-macOS-#{arch}.dmg"
  name "Sciget App"
  desc "Desktop application for scientific computing"
  homepage "https://sciget.org/"

  auto_updates true
  depends_on macos: :monterey

  app "ScigetApp.app"

  zap trash: [
    "~/Library/Application Support/neurodeskapp",
    "~/Library/Caches/org.neurodesk.neurodeskapp*",
    "~/Library/Logs/neurodeskapp",
    "~/Library/Preferences/org.neurodesk.neurodeskapp.plist",
    "~/Library/Saved Application State/org.neurodesk.neurodeskapp.savedState",
  ]
end

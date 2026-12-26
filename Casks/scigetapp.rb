cask "scigetapp" do
  arch arm: "arm64", intel: "x64"

  version "2.2.4"
  sha256 arm: "5d31bb55135f626aa1960fff449e9ad343498e62ef64257edd43f61ae918947b", intel: "56f3fa49305e62b3728565b4c22060fd323ca57d867e1b8c0a044935a27ee000"

  url "https://github.com/scigetorg/neurodesk-app/releases/download/v#{version}/ScigetApp-Setup-macOS-#{arch}.dmg"
  name "Sciget App"
  desc "Desktop application for scientific computing"
  homepage "https://sciget.org/"

  depends_on macos: :monterey
  auto_updates true

  app "ScigetApp.app"

  zap trash: [
    "~/Library/Application Support/neurodeskapp",
    "~/Library/Preferences/org.neurodesk.neurodeskapp.plist",
    "~/Library/Saved Application State/org.neurodesk.neurodeskapp.savedState",
  ]
end

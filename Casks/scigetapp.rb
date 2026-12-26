cask "scigetapp" do
  arch arm: "arm64", intel: "x64"

  version "2.2.3"
  sha256 arm: "52af2f00adefe6f4932ce343c26c8b82633161754c7d62a857c4fbba3b10acea", intel: "fed1f2efc5242a94d2e19a6274cd54ca66cbd5605ef789492c26e2bc3d69d30d"

  url "https://github.com/scigetorg/neurodesk-app/releases/download/v#{version}/ScigetApp-Setup-macOS-#{arch}.dmg"
  name "Sciget App"
  desc "Desktop application for scientific computing"
  homepage "https://sciget.org/"

  depends_on macos: :monterey

  app "ScigetApp.app"

  zap trash: [
    "~/Library/Application Support/neurodeskapp",
    "~/Library/Preferences/org.neurodesk.neurodeskapp.plist",
    "~/Library/Saved Application State/org.neurodesk.neurodeskapp.savedState",
  ]
end

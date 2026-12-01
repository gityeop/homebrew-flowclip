cask "flowclip" do
  version "1.0.26"
  sha256 "9b0b76febea1474d4ee9e2015745c04de59df50e9d580732a7b463fefba03390"

  url "https://github.com/gityeop/FlowClip/releases/download/v#{version}/FlowClip.zip"
  name "FlowClip"
  desc "Clipboard manager with Queue support (Fork of Maccy)"
  homepage "https://github.com/gityeop/FlowClip"

  auto_updates true
  conflicts_with cask: "maccy"
  depends_on macos: :sonoma

  app "FlowClip.app"

  uninstall quit: "com.gityeop.FlowClip"

  zap trash: [
    "~/Library/Application Support/FlowClip",
    "~/Library/Preferences/com.gityeop.FlowClip.plist",
  ]
end

cask "xtools" do
  version "26.12.16"
  sha256 arm:   "c4c915ebab480efff77d673dc4ef8226c860a0d0f78ca1167e919270078a2bdc",
         intel: "c4c915ebab480efff77d673dc4ef8226c860a0d0f78ca1167e919270078a2bdc"

  on_arm do
    url "https://github.com/XueshiQiao/XTools/releases/download/v26.12.16/XTools.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/XTools/releases/download/v26.12.16/XTools.dmg"
  end

  name "XTools"
  desc "Menu bar toolbox of small macOS system utilities, one per tab"
  homepage "https://github.com/XueshiQiao/XTools"

  livecheck do
    url "https://github.com/XueshiQiao/XTools/releases/latest/download/latest.json"
    strategy :page_match
    regex(/"version"\s*:\s*"([^"]+)"/i)
  end

  auto_updates true
  depends_on macos: :ventura

  app "XTools.app"
end

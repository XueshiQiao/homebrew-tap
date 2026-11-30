cask "ccswitcher" do
  version "2.3.0"
  sha256 arm:   "4ac05629ab5d7c2d51929b34defebdb105d8f4862e619cadf75bdf791267886d",
         intel: "4ac05629ab5d7c2d51929b34defebdb105d8f4862e619cadf75bdf791267886d"

  on_arm do
    url "https://github.com/XueshiQiao/CCSwitcher/releases/download/v2.3.0/CCSwitcher.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/CCSwitcher/releases/download/v2.3.0/CCSwitcher.dmg"
  end

  name "CCSwitcher"
  desc "Menu bar app to manage and switch between Claude Code accounts"
  homepage "https://github.com/XueshiQiao/CCSwitcher"

  livecheck do
    url "https://github.com/XueshiQiao/CCSwitcher/releases/latest/download/latest.json"
    strategy :page_match
    regex(/"version"\s*:\s*"([^"]+)"/i)
  end

  auto_updates true

  app "CCSwitcher.app"
end

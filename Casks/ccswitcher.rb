cask "ccswitcher" do
  version "2.3.1"
  sha256 arm:   "6c2fccfa7fd0b99aa4f6061422d83e664ba498ce8772104e9bbba68a96fc3e38",
         intel: "6c2fccfa7fd0b99aa4f6061422d83e664ba498ce8772104e9bbba68a96fc3e38"

  on_arm do
    url "https://github.com/XueshiQiao/CCSwitcher/releases/download/v2.3.1/CCSwitcher.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/CCSwitcher/releases/download/v2.3.1/CCSwitcher.dmg"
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

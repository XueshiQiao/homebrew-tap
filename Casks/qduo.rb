cask "qduo" do
  version "26.12.42"
  sha256 arm:   "99bc880c9727c54fef8dbf6724b1530f57aa7fddd672c115f9939d97db37a6fb",
         intel: "99bc880c9727c54fef8dbf6724b1530f57aa7fddd672c115f9939d97db37a6fb"

  on_arm do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.42/QDuo.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.42/QDuo.dmg"
  end

  name "QDuo"
  desc "Popup of your own actions, including AI prompts, for selected text"
  homepage "https://github.com/XueshiQiao/qduo"

  livecheck do
    url "https://github.com/XueshiQiao/qduo/releases/latest/download/latest.json"
    strategy :page_match
    regex(/"version"\s*:\s*"([^"]+)"/i)
  end

  auto_updates true
  depends_on macos: :ventura

  app "QDuo.app"
end

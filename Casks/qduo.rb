cask "qduo" do
  version "26.12.35"
  sha256 arm:   "071935c5304f68ce37dffe1df141808b393ac11e816c41af5190af19a6853d06",
         intel: "071935c5304f68ce37dffe1df141808b393ac11e816c41af5190af19a6853d06"

  on_arm do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.35/QDuo.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.35/QDuo.dmg"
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

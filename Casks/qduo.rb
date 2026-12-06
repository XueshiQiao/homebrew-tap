cask "qduo" do
  version "26.12.34"
  sha256 arm:   "4f7ec7031cd126f82d8ca3734ef36ef26e1fd917b0c0ee600dfb175ff9ddc2f2",
         intel: "4f7ec7031cd126f82d8ca3734ef36ef26e1fd917b0c0ee600dfb175ff9ddc2f2"

  on_arm do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.34/QDuo.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.34/QDuo.dmg"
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

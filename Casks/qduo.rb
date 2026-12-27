cask "qduo" do
  version "26.12.40"
  sha256 arm:   "28eba7ec6e637126c69b6756b319aac3f6994f5bd045f89c6786a5461868d367",
         intel: "28eba7ec6e637126c69b6756b319aac3f6994f5bd045f89c6786a5461868d367"

  on_arm do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.40/QDuo.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.40/QDuo.dmg"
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

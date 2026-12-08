cask "qduo" do
  version "26.12.37"
  sha256 arm:   "3a395823f862bffb579e286ab5541b617cb7660c245c11e15c8942b45952b499",
         intel: "3a395823f862bffb579e286ab5541b617cb7660c245c11e15c8942b45952b499"

  on_arm do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.37/QDuo.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.37/QDuo.dmg"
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

cask "qduo" do
  version "26.12.36"
  sha256 arm:   "de18351aa9f9737ff05a9eef08d669cefdc9a9935d48009eb6ee94567d2e044f",
         intel: "de18351aa9f9737ff05a9eef08d669cefdc9a9935d48009eb6ee94567d2e044f"

  on_arm do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.36/QDuo.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.36/QDuo.dmg"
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

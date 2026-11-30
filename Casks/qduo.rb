cask "qduo" do
  version "26.11.33"
  sha256 arm:   "bc207451b5e7d230b0f63b3cf6300ac99228d55230dd2f569ff2a957c8e23962",
         intel: "bc207451b5e7d230b0f63b3cf6300ac99228d55230dd2f569ff2a957c8e23962"

  on_arm do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.11.33/QDuo.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.11.33/QDuo.dmg"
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

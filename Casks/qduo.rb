cask "qduo" do
  version "26.12.44"
  sha256 arm:   "939f0badd59b9ef16059205fa6e2b3d42ae8e999dc428cae1806791c24888b7c",
         intel: "939f0badd59b9ef16059205fa6e2b3d42ae8e999dc428cae1806791c24888b7c"

  on_arm do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.44/QDuo.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.44/QDuo.dmg"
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

cask "qduo" do
  version "26.11.32"
  sha256 arm:   "cd44d31e9ca18cce58c763d4cb89344c27d8b1c127a5d5a938ab8ac8646cd05a",
         intel: "cd44d31e9ca18cce58c763d4cb89344c27d8b1c127a5d5a938ab8ac8646cd05a"

  on_arm do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.11.32/QDuo.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.11.32/QDuo.dmg"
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

cask "qduo" do
  version "26.12.38"
  sha256 arm:   "4c0e9a41deeaa0297263bbf2868c380486f10d242a92cea6e6515cff28008346",
         intel: "4c0e9a41deeaa0297263bbf2868c380486f10d242a92cea6e6515cff28008346"

  on_arm do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.38/QDuo.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.38/QDuo.dmg"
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

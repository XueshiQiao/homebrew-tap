cask "qduo" do
  version "26.12.41"
  sha256 arm:   "63a556d070f9db8c9159b51199e5504c165ce82f2c4fbbf900556be3683f432d",
         intel: "63a556d070f9db8c9159b51199e5504c165ce82f2c4fbbf900556be3683f432d"

  on_arm do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.41/QDuo.dmg"
  end
  on_intel do
    url "https://github.com/XueshiQiao/qduo/releases/download/v26.12.41/QDuo.dmg"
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

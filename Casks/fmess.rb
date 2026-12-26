cask "fmess" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.44"
  sha256 arm:   "aa7b3531ade496a20fa7007ffa558255ebcc20d3216402954e33d3e7362bafed",
         intel: "edec0a05cbb64b05ebd6dd5980c59bbc508b124fc33e979fa27517f2193c51bc"

  url "https://github.com/toanbku/fmess/releases/download/v#{version}/fMess_#{version}_#{arch}.dmg"
  name "fMess"
  desc "Desktop app for Facebook Messenger"
  homepage "https://fmess.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "fMess.app"

  zap trash: [
    "~/Library/Application Support/io.github.toanbku.fmess",
    "~/Library/Caches/io.github.toanbku.fmess",
    "~/Library/HTTPStorages/io.github.toanbku.fmess.binarycookies",
    "~/Library/Preferences/io.github.toanbku.fmess.plist",
    "~/Library/WebKit/io.github.toanbku.fmess",
  ]
end

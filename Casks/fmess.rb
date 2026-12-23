cask "fmess" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.40"
  sha256 arm:   "02f394e542f5086e3b025b3d5af82863c53e8320cce1d1f523a38e2d2e908fc5",
         intel: "bee6503dd702f029f72b3eef5af7f6548947172721cc4835c2822514571f16ba"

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

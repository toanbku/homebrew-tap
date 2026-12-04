cask "fmess" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.39"
  sha256 arm:   "cf3ada90b33be532e11f592bac9f4f8f0a7a54dc249763a8b316743d57f5eadd",
         intel: "deae7b9f945ffe08313b8d4f1a4c63e4464751608268b514f63944fbca3ef119"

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

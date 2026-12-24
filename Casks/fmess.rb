cask "fmess" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.42"
  sha256 arm:   "50da2a820a9c3dea5c7088881870db91744215aaa80bc6aba4e404dac693d86b",
         intel: "4892b01ee855d0468436aa635a8360dc954dae317550c6d84baea4148246d278"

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

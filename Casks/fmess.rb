cask "fmess" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.43"
  sha256 arm:   "5b6f8ec922b85e7ceb4900441710656c98763e5fe7d4d16142db848f4b1b7aa7",
         intel: "f2ea1cbcad3c7c1c7333cfbff24c9364c322b135b3a76636025701552557e7e5"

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

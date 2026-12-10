cask "hairsplit" do
  version "0.2.29"
  sha256 "819e3feebe4acf719baf1d8f071221b7db04d2d1f982d9ec87619dc0d5a8907c"

  url "https://hairsplit.com/download/Hairsplit_#{version}_universal.dmg"
  name "Hairsplit"
  desc "Compare and merge files and folders"
  homepage "https://hairsplit.com/"

  livecheck do
    url "https://hairsplit.com/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :monterey

  app "Hairsplit.app"
  binary "#{appdir}/Hairsplit.app/Contents/MacOS/hairsplit"

  zap trash: [
    "~/Library/Application Support/dk.appstogo.hairsplit",
    "~/Library/Caches/dk.appstogo.hairsplit",
    "~/Library/Caches/hairsplit",
    "~/Library/Preferences/dk.appstogo.hairsplit.plist",
    "~/Library/WebKit/dk.appstogo.hairsplit",
    "~/Library/WebKit/hairsplit",
  ]
end

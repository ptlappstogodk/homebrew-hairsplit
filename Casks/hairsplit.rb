cask "hairsplit" do
  version "1.1.0"
  sha256 "83690e3cfcbe9f2489642fe85e76d77e730f9ee471100f1f53bc0f98f25315b3"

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

cask "hairsplit" do
  version "1.0.1"
  sha256 "3e1fe023f3294b5c791886bf5925d1270f492896bfb7a212cf197fbd29b83c8e"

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

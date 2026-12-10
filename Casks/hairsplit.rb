cask "hairsplit" do
  version "0.2.30"
  sha256 "806fd23db6cf837bd6f18f52abb08bfb5156633b8fc0f685cfc14b87659edf7f"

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

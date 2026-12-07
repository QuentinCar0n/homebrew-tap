cask "vitals" do
  version "1.3.1"
  sha256 "1094855dbe01bac2bc990a165524aed35da696777765fcc9d91384112317b435"

  url "https://github.com/QuentinCar0n/vitals-releases/releases/download/v#{version}/Vitals-#{version}.zip"
  name "Vitals"
  desc "Menu bar system monitor with a disk cleaner"
  homepage "https://github.com/QuentinCar0n/vitals-releases"

  depends_on macos: :sequoia

  app "Vitals.app"

  uninstall quit: "me.somalabs.vitals"

  zap trash: [
    "~/Library/Application Support/Vitals",
    "~/Library/Logs/Vitals",
  ]
end

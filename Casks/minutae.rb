cask "minutae" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.1"
  sha256 arm:   "3cae0f005fb5a64b9476534688f785a1e901cda46e5824e0c19a007879e3814d",
         intel: "c09055f64fc4cfc7db21cd0c0b4f794c446861257e382f141ee5c3792517cf34"

  url "https://github.com/CinematicGenius007/minutae/releases/download/v#{version}/Minutae_#{version}_#{arch}.dmg"
  name "Minutae"
  desc "Local-first meeting notes and dictation"
  homepage "https://github.com/CinematicGenius007/minutae"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Minutae.app"

  uninstall quit: "com.nebula.minutae"

  # Leave ~/Library/Minutae intact, including recordings and transcripts.
  zap trash: [
    "~/Library/Caches/com.nebula.minutae",
    "~/Library/Saved Application State/com.nebula.minutae.savedState",
  ]

  caveats <<~EOS
    Minutae is not notarized. After the first blocked launch, go to
    System Settings > Privacy & Security > Open Anyway.
    Homebrew 7 carries this approval forward on upgrades signed with the same identity.
    Update with: brew upgrade --cask minutae
  EOS
end

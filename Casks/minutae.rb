cask "minutae" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "2115050e8e50aab631dee2e6903a58eae15a1956be0950a18d3d21c37bc7aae4",
         intel: "c6c52b80b06fea521f143f4949b183d5ec7ced664d9a642f6d75900df30698e1"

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

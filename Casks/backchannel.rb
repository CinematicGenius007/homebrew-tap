cask "backchannel" do
  version "2.1.1"
  on_arm do
    sha256 "da90bc803d37b4426bfb6aaef0dbd3c3cb3a7a8325a0c6b4752f9a849f08055c"
    url "https://github.com/CinematicGenius007/back-channel/releases/download/v2.1.1/backchannel-desktop_2.1.1_darwin_arm64.zip"
  end
  on_intel do
    sha256 "f153d9aa2f2b428f8db2f9b9ccf7062ee747fd28cbba84cb16fc766d45567c90"
    url "https://github.com/CinematicGenius007/back-channel/releases/download/v2.1.1/backchannel-desktop_2.1.1_darwin_amd64.zip"
  end
  name "backchannel"
  desc "Desktop client for backchannel"
  homepage "https://github.com/CinematicGenius007/back-channel"
  depends_on macos: :big_sur
  app "backchannel.app"
  caveats <<~EOS
    backchannel is not notarized, so macOS blocks its first launch. To approve it,
    open System Settings > Privacy & Security and choose "Open Anyway".
  EOS
end

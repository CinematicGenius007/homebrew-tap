cask "backchannel" do
  version "2.1.0"
  on_arm do
    sha256 "eb118cb0e534a039843ed7c56307aa672c57ac34841a69937dafc0a1fd2be523"
    url "https://github.com/CinematicGenius007/back-channel/releases/download/v2.1.0/backchannel-desktop_2.1.0_darwin_arm64.zip"
  end
  on_intel do
    sha256 "13017df57ec193b1806e0057bc160c41d5c1292f34f0818e254e84be02b6b50b"
    url "https://github.com/CinematicGenius007/back-channel/releases/download/v2.1.0/backchannel-desktop_2.1.0_darwin_amd64.zip"
  end
  name "backchannel"
  desc "Desktop client for backchannel"
  homepage "https://github.com/CinematicGenius007/back-channel"
  depends_on macos: :big_sur
  app "backchannel.app"
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/backchannel.app"]
  end
end

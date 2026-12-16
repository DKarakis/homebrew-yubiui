cask "yubiui" do
  version "0.2.0"
  sha256 "46663d2a043670694091cea29dec491a7a38173d68a61080289706cbf7213866"

  url "https://github.com/DKarakis/yubiUI-desktop/releases/download/v#{version}/yubiUI-#{version}.dmg"
  name "yubiUI"
  desc "YubiKey management application with Turkish and English interfaces"
  homepage "https://github.com/DKarakis/yubiUI-desktop"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "yubiUI.app"

  caveats <<~EOS
    yubiUI requires a supported YubiKey. macOS may request Input Monitoring permission for OTP/FIDO USB HID access. Smart-card features such as Authenticator and PIV remain available without it.
  EOS
end

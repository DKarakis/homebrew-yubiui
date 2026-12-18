cask "yubiui" do
  version "0.2.2"
  sha256 "864abd49090e9b2177b20879329e797e811de8bd2311e5db2ebfc6764278e4d1"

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

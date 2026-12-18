cask "yubiui" do
  version "0.2.1"
  sha256 "ebbca80b0b7f58efc1fc8399c4ee70ed9f8e5aef68338b90ceb51a9ab7636bc6"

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

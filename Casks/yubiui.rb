cask "yubiui" do
  version "0.1.0"
  sha256 "7be1ac91d04b82581880d2dd314dab93e334d664418f1d9efefd35cfac6b0ddb"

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

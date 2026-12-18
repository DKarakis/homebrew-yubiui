cask "yubiui" do
  version "0.2.3"
  sha256 "474b415b9e19e0d937922797de96dc998a7d9cd0880181810a9c04ac9716bdd3"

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

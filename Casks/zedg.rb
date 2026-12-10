cask "zedg" do
  version "1.32.0"

  on_arm do
    url "https://github.com/x6nux-oss/zed-globalization/releases/download/v1.32.0/zedg-zh-cn-macos-aarch64-v1.32.0.dmg"
    sha256 "fe62c918fae2a03a860d9cb899bec10c5717d1f34e10c061fbd8629c0c208b62"
  end
  on_intel do
    url "https://github.com/x6nux-oss/zed-globalization/releases/download/v1.32.0/zedg-zh-cn-macos-x86_64-v1.32.0.dmg"
    sha256 "fed85609c5ade7f9f187c9cea6334435bd4c460defa06c42baeca49a3ddde11e"
  end

  name "ZedG"
  desc "Zed Editor (Localized / 汉化版)"
  homepage "https://github.com/x6nux-oss/zed-globalization"

  depends_on macos: ">= :ventura"

  app "ZedG.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-rd", "com.apple.quarantine", "#{appdir}/ZedG.app"]
  end

  zap trash: [
    "~/Library/Application Support/Zed",
    "~/Library/Caches/dev.zed.ZedG",
    "~/Library/Preferences/dev.zed.ZedG.plist",
  ]
end

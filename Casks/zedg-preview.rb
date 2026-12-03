cask "zedg-preview" do
  version "1.32.0-pre"

  on_arm do
    url "https://github.com/x6nux-oss/zed-globalization/releases/download/v1.32.0-pre/zedg-zh-cn-macos-aarch64-v1.32.0-pre.dmg"
    sha256 "d054f705df3c32a36db886fa56bc9efbf3c35c93d09c120cfa672ffeeb9de286"
  end
  on_intel do
    url "https://github.com/x6nux-oss/zed-globalization/releases/download/v1.32.0-pre/zedg-zh-cn-macos-x86_64-v1.32.0-pre.dmg"
    sha256 "3c111bdd41a8fbc2c6015a54973229131633163ed4c85a8fdf073a18ed31fad8"
  end

  name "ZedG"
  desc "Zed Editor (Localized / 汉化版) - Preview"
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

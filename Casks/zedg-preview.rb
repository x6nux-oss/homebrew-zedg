cask "zedg-preview" do
  version "1.33.0-pre"

  on_arm do
    url "https://github.com/x6nux-oss/zed-globalization/releases/download/v1.33.0-pre/zedg-zh-cn-macos-aarch64-v1.33.0-pre.dmg"
    sha256 "7bef3003fff2554bc1ffed8cd294717a2440d7aa60cc0c379f923b69b1165802"
  end
  on_intel do
    url "https://github.com/x6nux-oss/zed-globalization/releases/download/v1.33.0-pre/zedg-zh-cn-macos-x86_64-v1.33.0-pre.dmg"
    sha256 "d06177dfc49a9b54fed4ce8c96f5405e1efb2a2b0d8d4c877d6731d548e6a4bb"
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

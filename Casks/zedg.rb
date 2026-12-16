cask "zedg" do
  version "1.33.0"

  on_arm do
    url "https://github.com/x6nux-oss/zed-globalization/releases/download/v1.33.0/zedg-zh-cn-macos-aarch64-v1.33.0.dmg"
    sha256 "3d883bd44c15c932573ee61ca3d8a3279bf321ddfb883dcb5c1dd4872f1fb1dd"
  end
  on_intel do
    url "https://github.com/x6nux-oss/zed-globalization/releases/download/v1.33.0/zedg-zh-cn-macos-x86_64-v1.33.0.dmg"
    sha256 "9c07b701534bcc198f8061f0b27c4e69da8e2560732abbc64109cf6b4b675f58"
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

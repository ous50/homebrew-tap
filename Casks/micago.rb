cask "micago" do
  os macos: "Mac", linux: "Linux"

  version "0.99.9"
  sha256 arm:          "90a55d49ad9071bf294ae3cb2a3cac4f205df2b1b4417a906a22994d4e508fb8",
         intel:        "90a55d49ad9071bf294ae3cb2a3cac4f205df2b1b4417a906a22994d4e508fb8",
         x86_64_linux: "c989a9174f3d70c456f917ec85258fec5196b9ee2781e92e9a5112442363b4b6"

  on_macos do
    url "https://github.com/cinmou/micaGO/releases/download/v#{version}/micaGO-#{version}-#{os}.dmg"

    auto_updates true
    depends_on macos: :ventura

    app "micaGO Companion.app"

    uninstall quit: "com.micago.companion"

    zap trash: [
      "~/.micago",
      "~/Library/Preferences/com.micago.companion.plist",
    ]
  end
  on_linux do
    url "https://github.com/cinmou/micaGO/releases/download/v#{version}/micaGO-#{version}-#{os}.tar.gz"

    depends_on arch: :x86_64

    binary "micaGO/mica_go"
  end

  language "zh-Hant", "zh-TW" do
    desc "自託管的 iMessage 橋接工具"
    on_macos do
      caveats <<~EOS
        `brew uninstall` 會保留 ~/.micago 中的配對資料。
        如需一併刪除（之後需要重新配對）：
          brew uninstall --zap micago
      EOS
    end
    "zh_TW"
  end
  language "zh-HK", "zh-MO" do
    desc "自託管嘅 iMessage 橋接工具"
    on_macos do
      caveats <<~EOS
        `brew uninstall` 會保留 ~/.micago 入面嘅配對資料。
        如需一併刪除（之後需要重新配對）：
          brew uninstall --zap micago
      EOS
    end
    "zh_TW"
  end
  language "zh", "CN" do
    desc "自托管的 iMessage 桥接工具"
    on_macos do
      caveats <<~EOS
        `brew uninstall` 会保留 ~/.micago 中的配对数据。
        如需一并删除（之后需要重新配对）：
          brew uninstall --zap micago
      EOS
    end
    "zh_CN"
  end
  language "en", default: true do
    desc "Self-hosted iMessage bridge"
    on_macos do
      caveats <<~EOS
        `brew uninstall` keeps your pairing data in ~/.micago.
        To remove it as well (you will need to pair again):
          brew uninstall --zap micago
      EOS
    end
    "en_US"
  end

  name "micaGO"
  homepage "https://github.com/cinmou/micaGO"

  livecheck do
    url :url
    strategy :github_latest
  end
end

cask "nexchat" do
  version "0.3.1"
  sha256 "a066e0878acc42c8d7088a5cd276c193ad594ad06cd97be404d6b344fef65ffc"

  url "https://github.com/1ay1/nexchat/releases/download/v#{version}/nexchat-#{version}-macos-arm64.dmg",
      verified: "github.com/1ay1/nexchat/"
  name "nexchat"
  desc "IRC client: HexChat continued, on GTK4 and in the terminal"
  homepage "https://1ay1.github.io/nexchat/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "nexchat.app"
  # `nexchat` (and `nexchat --tui`) in the terminal: a wrapper, not a
  # symlink, so the app still finds its bundle and nexchat-tui beside it
  command_wrapper "nexchat", executable: "#{appdir}/nexchat.app/Contents/MacOS/nexchat"

  # the app is ad-hoc signed, not notarized yet: without this, macOS refuses
  # to open it the first time. Installing it with brew is the consent.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/nexchat.app"], must_succeed: false
  end

  zap trash: [
    "~/.config/nexchat",
    "~/Library/Caches/io.github.nexchat",
    "~/Library/Preferences/io.github.nexchat.plist",
    "~/Library/Saved Application State/io.github.nexchat.savedState",
  ]
end

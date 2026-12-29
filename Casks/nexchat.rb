cask "nexchat" do
  version "0.5.2"
  sha256 "ad7b2529d306c9fad73021c747ad337607916e56d7e2b214600f8604c7cbb1fb"

  url "https://github.com/1ay1/nexchat/releases/download/v#{version}/nexchat-#{version}-macos-arm64.dmg",
      verified: "github.com/1ay1/nexchat/"
  name "nexchat"
  desc "IRC client: HexChat continued, in a window and in the terminal"
  homepage "https://1ay1.github.io/nexchat/"

  # the newest release that has its Mac build: a release can be out before it
  livecheck do
    url :url
    strategy :github_releases do |json|
      json.map do |release|
        next if release["draft"] || release["prerelease"]
        next if release["assets"].none? { |asset| asset["name"].end_with?("-macos-arm64.dmg") }

        release["tag_name"].delete_prefix("v")
      end
    end
  end

  depends_on arch: :arm64
  depends_on :macos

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

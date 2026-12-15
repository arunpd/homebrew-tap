cask "quillpress" do
  version "1.2.0"
  sha256 "22c6a182d8e2212f86e14954f1ff2d685acd282b20c8f0496049895ab708083e"

  url "https://github.com/arunpd/quillpress/releases/download/v#{version}/QuillPress-#{version}.dmg",
      verified: "github.com/arunpd/quillpress/"
  name "QuillPress"
  desc "Native SwiftUI macOS editorial writing studio for WordPress"
  homepage "https://wpoid.com/quillpress/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "QuillPress.app"

  zap trash: [
    "~/Library/Application Support/QuillPress",
    "~/Library/Preferences/org.quillpress.QuillPress.plist",
  ]
end

cask "quillpress" do
  version "1.0.0"
  sha256 "aebb56c181312d2192befcce21c5d61f7555492701a610cd8abea9bda8b9cd0a"

  url "https://github.com/arunpd/quillpress/releases/download/v#{version}/QuillPress-#{version}.dmg",
      verified: "github.com/arunpd/quillpress/"
  name "QuillPress"
  desc "Native SwiftUI macOS editorial writing studio for WordPress"
  homepage "https://wpoid.com/quillpress-pro/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "QuillPress.app"

  zap trash: [
    "~/Library/Application Support/QuillPress",
    "~/Library/Preferences/org.quillpress.QuillPress.plist",
  ]
end

cask "sqlvanta" do
  arch arm: "arm64", intel: "x64"

  version "2.2.0"
  sha256 arm:   "edcf9ecf00f14a6da38a91bfb7f19d6f541a368efc69bce3a0119ba30f1e647b",
         intel: "5c3e73ec447ed7ea06eace8ccd709cbf5b1812e94bdac63595f0245e1544ea67"

  url "https://github.com/senthilnasa/sqlvanta/releases/download/v#{version}/sqlvanta-macos-#{arch}.dmg",
      verified: "github.com/senthilnasa/sqlvanta/"
  name "SQLvanta"
  desc "Database client for MySQL, PostgreSQL, SQL Server, SQLite, Oracle and more"
  homepage "https://sqlvanta.senthilnasa.me/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "SQLvanta.app"
  binary "#{appdir}/SQLvanta.app/Contents/MacOS/sqlvanta-cli"

  caveats <<~EOS
    SQLvanta is not notarized by Apple yet. If macOS refuses to open it, allow it
    under System Settings > Privacy & Security.
  EOS
end

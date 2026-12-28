cask "sqlvanta" do
  arch arm: "arm64", intel: "x64"

  version "2.4.0"
  sha256 arm:   "15afa3b8a82bda7c4a4af6d98db80170f88d15756f1845cf255a11e9f6f03676",
         intel: "e2e81eafb7ab853afe8e34ca3b72e5bce6347a508e9efcb5ccd147d7ddc9378c"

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

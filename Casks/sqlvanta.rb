cask "sqlvanta" do
  arch arm: "arm64", intel: "x64"

  version "2.4.1"
  sha256 arm:   "bc129c4b5dbfa91e1ffd2b5b15c9d9afcd6e40b20e0c7f8251c0dbebc511f736",
         intel: "5fbeeb9f1f7670e59f3c4814d6e1281e2a51ca44c7389f3be631cc8e731526ca"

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

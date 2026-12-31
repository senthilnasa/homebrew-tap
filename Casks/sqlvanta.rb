cask "sqlvanta" do
  arch arm: "arm64", intel: "x64"

  version "2.5.0"
  sha256 arm:   "e623346e3f366db2a328d0bdaa12dee3a45b4f04d88fd4b472da49bac71de1c5",
         intel: "9cea961b7f22a39f74c5fba364da1523a9281645319fdecc371a30920ce7f4c9"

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
end

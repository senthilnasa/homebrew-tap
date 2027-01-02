cask "sqlvanta" do
  arch arm: "arm64", intel: "x64"

  version "2.6.0"
  sha256 arm:   "d2a496d6103a96d78f2a0d1b483868a4033e7f34323608267ad5458032dc9f96",
         intel: "2c8e8d8a133ebeb5582caec69e57740b14b39a376536ba3d7af9191459af3151"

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

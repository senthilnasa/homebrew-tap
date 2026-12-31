cask "sqlvanta" do
  arch arm: "arm64", intel: "x64"

  version "2.5.1"
  sha256 arm:   "e928fa680c5e8f09ba926df2048d6ab6325de1f4cc17cd4c6ad1fd545f1ca9f1",
         intel: "6ed5d78009dcf1f54d00d0e5defe836c21f54bc6bb4648a31d6b61bb586983db"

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

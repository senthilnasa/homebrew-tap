cask "sqlvanta" do
  arch arm: "arm64", intel: "x64"

  version "2.4.2"
  sha256 arm:   "9382542196afc23083564d8f91543338f442c24977fd983a79a2591c1840313c",
         intel: "5166c4d9b5eb837ddeb9536d2054fcf519a5b62b17c52a49ca2a2e699973c37f"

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

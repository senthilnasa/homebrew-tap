cask "sqlvanta" do
  arch arm: "arm64", intel: "x64"

  version "2.1.0"
  sha256 arm:   "30094919def9af5a46166b3c2da971c388c5ca7d0bf861a8c3d6f0e986a14fef",
         intel: "8cd1f285b3a01f50891bbdc816ea9a94977e75540fadf8c36e3a1cc8fcaa69a0"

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

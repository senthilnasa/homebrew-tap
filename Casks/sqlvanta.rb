cask "sqlvanta" do
  arch arm: "arm64", intel: "x64"

  version "2.3.0"
  sha256 arm:   "75d3dc0c1f49763530ed1b47e035d54ea62e912d58156e90790c2bdb69bc82fa",
         intel: "c9bc1b5d710834b6f860bce767d96409b1e05c5740788b651c9f37c15a0706f3"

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

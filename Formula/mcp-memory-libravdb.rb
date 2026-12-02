class McpMemoryLibravdb < Formula
  desc "MCP server for the libravdbd cognitive memory kernel"
  homepage "https://github.com/xDarkicex/mcp-libravdb-server"
  version "0.1.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/xDarkicex/mcp-libravdb-server/releases/download/v0.1.3/mcp-memory-libravdb-darwin-arm64"
      sha256 "cfe5f749bac0098ea1bbcc50bcbb56448e62feed7e1e329ea248ef1fb1a3b597"
    else
      url "https://github.com/xDarkicex/mcp-libravdb-server/releases/download/v0.1.3/mcp-memory-libravdb-darwin-amd64"
      sha256 "60895116b437fb95c34c80af966db24e268840ddd98aed5b7bf51adb86a657dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/xDarkicex/mcp-libravdb-server/releases/download/v0.1.3/mcp-memory-libravdb-linux-arm64"
      sha256 "5f129ca9e1eefba7c0b789dbda1bf47a93d9772c3e1cc1eb551149ec17271c58"
    else
      url "https://github.com/xDarkicex/mcp-libravdb-server/releases/download/v0.1.3/mcp-memory-libravdb-linux-amd64"
      sha256 "df6c542d57930d9146a869d5d5eaddaa9b965504dc032bdd83df1d26f1a8accb"
    end
  end

  def install
    bin.install Dir["*"].first => "mcp-memory-libravdb"
  end

  test do
    system "#{bin}/mcp-memory-libravdb", "--version"
  end
end

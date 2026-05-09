class Mpal < Formula
  desc "MarketPal deterministic portfolio-planning CLI and MCP server"
  homepage "https://github.com/reVrost/mpal-cli"
  url "https://github.com/reVrost/mpal-cli/archive/bcfda99efd929b279f7ab97cb04317f81332580f.tar.gz"
  version "0.1.0"
  sha256 "663a6f6255fb4e6347bd4404d83d1962b19de96311f5e6eb7b1a3b70593443ea"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"mpal"), "./cmd/mpal"
    system "go", "build", *std_go_args(output: bin/"mpal-mcp"), "./cmd/mpal-mcp"
  end

  test do
    output = shell_output("#{bin}/mpal capabilities --json")
    assert_match "strategy run", output
    assert_match "live_trade_execution", output
  end
end

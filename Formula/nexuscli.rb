class Nexuscli < Formula
  desc "Local-first agent layer for tabular data — drop a sheet, get an MCP server"
  homepage "https://nexuscli.dev"
  url "https://registry.npmjs.org/@pixeldesigns/nexus/-/nexus-0.3.3.tgz"
  sha256 "93126c2ae3c6d6b6bb8a96759ba9ed3ec99d91c91d6b541c22264df7fc841b3b"
  license "MIT"

  depends_on "node@22"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nexus --version")
  end
end

class DashCli < Formula
  desc "Access Growth Channels and review customer feedback in Dash"
  homepage "https://github.com/super-intelligence-labs/homebrew-dash"
  url "https://github.com/super-intelligence-labs/homebrew-dash/releases/download/dash-cli-v0.4.1/dash-cli-0.4.1-macos-arm64.tar.gz"
  version "0.4.1"
  sha256 "b170d3f277636eb68b104d2d6cf9bbb63451a95688276dd1445a28ffd2e31334"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dash-cli"
    pkgshare.install "skills", "openapi.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dash-cli --version")
  end
end

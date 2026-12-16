class DashCli < Formula
  desc "Access Growth Channels and review customer feedback in Dash"
  homepage "https://github.com/super-intelligence-labs/homebrew-dash"
  url "https://github.com/super-intelligence-labs/homebrew-dash/releases/download/dash-cli-v0.3.3/dash-cli-0.3.3-macos-arm64.tar.gz"
  version "0.3.3"
  sha256 "59ba3a00e2716f63b2239c3e55778c75e07b2e752da0cfe02069e9dfa69f7d3d"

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

class DashCli < Formula
  desc "Access Growth Channels and review customer feedback in Dash"
  homepage "https://github.com/super-intelligence-labs/homebrew-dash"
  url "https://github.com/super-intelligence-labs/homebrew-dash/releases/download/dash-cli-v0.3.0/dash-cli-0.3.0-macos-arm64.tar.gz"
  version "0.3.0"
  sha256 "634af59babe171e0043918f04b949dfb48427410199b449db6cc89ab12685dae"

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

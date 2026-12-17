class DashCli < Formula
  desc "Access Growth Channels and review customer feedback in Dash"
  homepage "https://github.com/super-intelligence-labs/homebrew-dash"
  url "https://github.com/super-intelligence-labs/homebrew-dash/releases/download/dash-cli-v0.4.0/dash-cli-0.4.0-macos-arm64.tar.gz"
  version "0.4.0"
  sha256 "3ce8c1f900132ae4093699571031b1fb174433b3a048ab50920fd8b42635bf36"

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

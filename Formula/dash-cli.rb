class DashCli < Formula
  desc "Access Growth Channels and review customer feedback in Dash"
  homepage "https://github.com/super-intelligence-labs/homebrew-dash"
  url "https://github.com/super-intelligence-labs/homebrew-dash/releases/download/dash-cli-v0.4.2/dash-cli-0.4.2-macos-arm64.tar.gz"
  version "0.4.2"
  sha256 "285130dbcc35fe1c52a745379b7f80f86c89391960f0af64eb510d3a04fc9621"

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

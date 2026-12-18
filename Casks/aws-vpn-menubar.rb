cask "aws-vpn-menubar" do
  version "0.2.1"
  sha256 "339724ede654235954a7361bba773eca379f990c845a6eaff0a117b537a66622"

  url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.2.1/AWSVPNMenuBar_0.2.1_macos.zip"
  name "AWS VPN Menu Bar"
  desc "Native macOS menu bar utility for aws-vpn-cli"
  homepage "https://github.com/camescasse/aws-vpn-cli"

  depends_on macos: ">= :ventura"

  app "AWSVPNMenuBar.app"

  uninstall quit: "dev.awsvpncli.menubar"

  caveats <<~EOS
    AWSVPNMenuBar connects to the aws-vpn-cli daemon at /var/run/aws-vpn-cli/daemon.sock.
    Install and start the CLI daemon if you haven't already:
      brew install camescasse/tap/aws-vpn-cli
      sudo brew services start aws-vpn-cli
  EOS
end

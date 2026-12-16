cask "aws-vpn-menubar" do
  version "0.2.0"
  sha256 "963daa190bf9eaa2c0af3c4d055bc2fceb1e67c72084effa6e056905d5d99c1c"

  url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.2.0/AWSVPNMenuBar_0.2.0_macos.zip"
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

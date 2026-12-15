cask "aws-vpn-menubar" do
  version "0.1.0"
  sha256 "12cb643684864615cb44648c510934acdc85f23ace20e5e776a1563e52b1bb7a"

  url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.1.0/AWSVPNMenuBar_0.1.0_macos.zip"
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

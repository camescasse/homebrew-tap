class AwsVpnCli < Formula
  desc "Standalone, zero-dependency AWS Client VPN CLI and daemon"
  homepage "https://github.com/camescasse/aws-vpn-cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.2.0/aws-vpn-cli_0.2.0_darwin_arm64.tar.gz"
      sha256 "36d372c695ccb0036272bb91831f30521ecb0561d33bf97ecdd3c1d7d4147f77"
    else
      url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.2.0/aws-vpn-cli_0.2.0_darwin_amd64.tar.gz"
      sha256 "376733de96c5417786365590c43ae4102e54dd9291fb4a65eaf205e1d74a3bac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.2.0/aws-vpn-cli_0.2.0_linux_arm64.tar.gz"
      sha256 "cf2f684d6c35c602bb32ff10bcc22427aa68ba0a54c86cc5a2334d587aa7ccc3"
    else
      url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.2.0/aws-vpn-cli_0.2.0_linux_amd64.tar.gz"
      sha256 "36956a9d01bae4f6a4ba79ebfa80cb463fb00931bcf2a498df286b987825ad5b"
    end
  end

  def install
    bin.install "aws-vpn-cli"
  end

  service do
    run OS.mac? ? [opt_bin/"aws-vpn-cli", "daemon", "--group", "staff"] : [opt_bin/"aws-vpn-cli", "daemon"]
    keep_alive true
    require_root true
    log_path var/"log/aws-vpn-cli.log"
    error_log_path var/"log/aws-vpn-cli.log"
  end

  def caveats
    <<~EOS
      Start the background VPN daemon so unprivileged CLI & Menu Bar clients work without sudo:
        sudo brew services start aws-vpn-cli
      Or install the LaunchDaemon directly on macOS:
        sudo #{opt_bin}/aws-vpn-cli service install --group staff
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aws-vpn-cli version")
  end
end

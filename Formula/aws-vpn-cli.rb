class AwsVpnCli < Formula
  desc "Standalone, zero-dependency AWS Client VPN CLI and daemon"
  homepage "https://github.com/camescasse/aws-vpn-cli"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.2.1/aws-vpn-cli_0.2.1_darwin_arm64.tar.gz"
      sha256 "0232d4ff849f7517d7792b7c830f8863a43ad1b372e81d8988d23170a887e818"
    else
      url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.2.1/aws-vpn-cli_0.2.1_darwin_amd64.tar.gz"
      sha256 "3e9fdd5f2c7d3e23e545ecef1ac87fb31b74ee3f97fb486264ec6deafdaaeccf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.2.1/aws-vpn-cli_0.2.1_linux_arm64.tar.gz"
      sha256 "b24695c0f05605390bd04991f437a8337191f4f18fed20d57f38457bccfef50a"
    else
      url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.2.1/aws-vpn-cli_0.2.1_linux_amd64.tar.gz"
      sha256 "11c7c7adc7b404d03ede1c2291e74cd945048e1809d15f471b9be71fee387a92"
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

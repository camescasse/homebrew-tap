class AwsVpnCli < Formula
  desc "Standalone, zero-dependency AWS Client VPN CLI and daemon"
  homepage "https://github.com/camescasse/aws-vpn-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.1.0/aws-vpn-cli_0.1.0_darwin_arm64.tar.gz"
      sha256 "e8f3eebe7c85c3c3642668afcf13f50316e9ded402b94fbadacb990e85e5131c"
    else
      url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.1.0/aws-vpn-cli_0.1.0_darwin_amd64.tar.gz"
      sha256 "9cbd06abdcbe62d1ce31cfdee8f668184c9b1b9ba100a5811c4fdb1601e90b09"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.1.0/aws-vpn-cli_0.1.0_linux_arm64.tar.gz"
      sha256 "d15b609a6a1142709998afb1de5a7c2a9971a6dc1892cef7eaa879495ee11707"
    else
      url "https://github.com/camescasse/aws-vpn-cli/releases/download/v0.1.0/aws-vpn-cli_0.1.0_linux_amd64.tar.gz"
      sha256 "1d4fe14547d6177cca1e74fa5923aafb50d9d46e6ae341439a098195ba605a61"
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

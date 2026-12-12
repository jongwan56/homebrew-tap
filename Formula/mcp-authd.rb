class McpAuthd < Formula
  desc "Local OAuth 2.1 & Bearer token daemon for remote Streamable HTTP MCP servers"
  homepage "https://github.com/jongwan56/mcp-authd"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jongwan56/mcp-authd/releases/download/v0.1.0/mcp-authd_0.1.0_darwin_arm64.tar.gz"
      sha256 "caefb7c86af7771f41b3cedb14f3b0b3c702db9aeb4d661ff39b2e83a835ab5e"
    end
    on_intel do
      url "https://github.com/jongwan56/mcp-authd/releases/download/v0.1.0/mcp-authd_0.1.0_darwin_amd64.tar.gz"
      sha256 "f21f41d8f97cc26cfd21d6baa7f10489c888da94d41958c79204eabb0c92cf1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jongwan56/mcp-authd/releases/download/v0.1.0/mcp-authd_0.1.0_linux_arm64.tar.gz"
      sha256 "3916f880e1a57b5dfcbce35c4bb28821ce7665aa112a199a6013b6dc18025098"
    end
    on_intel do
      url "https://github.com/jongwan56/mcp-authd/releases/download/v0.1.0/mcp-authd_0.1.0_linux_amd64.tar.gz"
      sha256 "6c3a263f906637370ec1f0cc83d44c456cac9b185a4d3d2d3243821dc8451757"
    end
  end

  def install
    bin.install "mcp-authd"
  end

  service do
    run [opt_bin/"mcp-authd", "serve"]
    keep_alive true
    log_path var/"log/mcp-authd.log"
    error_log_path var/"log/mcp-authd.log"
  end

  def caveats
    <<~EOS
      To start mcp-authd in the background:
        brew services start mcp-authd
      Or install a native user service directly:
        mcp-authd install-service
    EOS
  end

  test do
    assert_match "v0.1.0", shell_output("#{bin}/mcp-authd version")
  end
end

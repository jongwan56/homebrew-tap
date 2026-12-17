class BwAgent < Formula
  desc "Use Bitwarden and Vaultwarden credentials with AI agents"
  homepage "https://github.com/jongwan56/bw-agent"
  url "https://github.com/jongwan56/bw-agent/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "b87b40a2864d72028619f84790c0ac6d09c37d0dc4a05e033f407365e09bea3a"
  license "MIT"

  depends_on "rust" => :build
  depends_on "bitwarden-cli"

  def install
    system "cargo", "install", *std_cargo_args
    pkgshare.install "skills"
  end

  def caveats
    <<~EOS
      The bundled agent skill is in:
        #{opt_pkgshare}/skills/bw-agent

      To set up the optional JavaScript passkey helper, follow the Node.js instructions:
        https://github.com/jongwan56/bw-agent#nodejs-wrapper-and-libraries
    EOS
  end

  test do
    ENV["BW_AGENT_HOME"] = testpath/"config"
    system bin/"bw-agent", "init", "--profile", "test",
           "--server", "https://vault.example.org", "--email", "user@example.org"
    profiles = JSON.parse(shell_output("#{bin}/bw-agent profiles"))
    assert_equal "test", profiles.fetch(0).fetch("name")
    assert_path_exists pkgshare/"skills/bw-agent/SKILL.md"
  end
end

class ContextEngine < Formula
  desc "Semantic code intelligence for coding assistants"
  homepage "https://context-engine.app"
  license :cannot_represent
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/context-engine-app/context-engine-mcp/releases/download/v0.2.0/context-engine-aarch64-apple-darwin.tar.gz"
    sha256 "9bcd3eada8aa79893f0d5eff33c6f201520e61c734be88bb52bf5dbfa0c13589"
  else
    url "https://github.com/context-engine-app/context-engine-mcp/releases/download/v0.2.0/context-engine-x86_64-apple-darwin.tar.gz"
    version "0.2.0"
    sha256 "a460e2dd609e35c05fca93f24f0118f7fd13c53c2a9883f1502ed05adcb723f4"
  end

  def install
    bin.install "context-engine"
    marker = '{"schema_version":1,"installation_method":"homebrew",' \
             '"distribution_repository":"context-engine-app/context-engine-mcp"}'
    File.write(
      bin/"context-engine-installation.json",
      marker + "\n",
    )
    (share/"doc"/"context-engine").install "LICENSE", "THIRD_PARTY_NOTICES.md", "README.txt"
  end

  test do
    version_output = shell_output("#{bin}/context-engine --version")
    assert_equal "context-engine #{version}", version_output.strip
    refute_match "UNLICENSED DEV BUILD", version_output

    shell_output(
      "env -u CONTEXT_ENGINE_API_KEY " \
      "-u CONTEXT_ENGINE_CONTROL_PLANE_URL " \
      "-u CONTEXT_ENGINE_LICENSE_CACHE_PATH " \
      "-u CONTEXT_ENGINE_LICENSE_BYPASS " \
      "#{bin}/context-engine license-check --force-online 2>&1",
      70,
    )
  end
end

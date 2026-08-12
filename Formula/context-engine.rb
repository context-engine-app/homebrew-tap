class ContextEngine < Formula
  desc "Semantic code intelligence for coding assistants"
  homepage "https://context-engine.app"
  license :cannot_represent
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/context-engine-app/context-engine-mcp/releases/download/v0.3.1/context-engine-aarch64-apple-darwin.tar.gz"
    sha256 "419e92ee1557e719bffb20109b28f6e28af0b39ec17426133f636f921e146f61"
  else
    url "https://github.com/context-engine-app/context-engine-mcp/releases/download/v0.3.1/context-engine-x86_64-apple-darwin.tar.gz"
    version "0.3.1"
    sha256 "bf197d06669447328306526274e14028161de6088f60cb45311e5935787289d2"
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

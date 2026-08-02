class ContextEngine < Formula
  desc "Semantic code intelligence for coding assistants"
  homepage "https://context-engine.app"
  license :cannot_represent
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/context-engine-app/context-engine-mcp/releases/download/v0.1.1/context-engine-aarch64-apple-darwin.tar.gz"
    sha256 "beea073f9e05d9ad0908762ad78a8a4befb353534b02c9a383f191a416d9cb53"
  else
    url "https://github.com/context-engine-app/context-engine-mcp/releases/download/v0.1.1/context-engine-x86_64-apple-darwin.tar.gz"
    version "0.1.1"
    sha256 "de95c5c46fe916b83e30544a4034dab6ba0770d6efbe450011ca76d1f6f37782"
  end

  def install
    bin.install "context-engine"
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

class ContextEngine < Formula
  desc "Semantic code intelligence for coding assistants"
  homepage "https://context-engine.app"
  license :cannot_represent
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/context-engine-app/context-engine-mcp/releases/download/v0.1.0/context-engine-aarch64-apple-darwin.tar.gz"
    sha256 "b149d93480f5ea5c726dbc16d67627ecde164b8dcd9a30f5af7aea272970be5c"
  else
    url "https://github.com/context-engine-app/context-engine-mcp/releases/download/v0.1.0/context-engine-x86_64-apple-darwin.tar.gz"
    version "0.1.0"
    sha256 "32d3c4a203f127277a668ad653c43083f62eeada02ee5842304eb48898ac39b5"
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

class Cybedefend < Formula
  desc "CybeDefend CLI — scan your code, fetch results, and enforce security policies"
  homepage "https://cybedefend.com"
  version "2.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CybeDefend/cybedefend-cli/releases/download/v2.0.1/cybedefend-darwin-arm64"
      sha256 "5bfa66436db68fe8f3494a612aa2cbcc2bc7bf57ce5c8b96ac3eade6b3e2871d"
    end
    on_intel do
      url "https://github.com/CybeDefend/cybedefend-cli/releases/download/v2.0.1/cybedefend-darwin-amd64"
      sha256 "e000a5f8ca681ccf9d99b91283a63eb4efacd4c254f354d10a572bc2f8e36d23"
    end
  end

  on_linux do
    on_arm do
      # No ARM64 Linux binary provided — fall back to amd64
      url "https://github.com/CybeDefend/cybedefend-cli/releases/download/v2.0.1/cybedefend-linux-amd64"
      sha256 "528ae1506c4f8ed033babd6b97a6916bc5e9d74a0e2922cb8306e76037822cfd"
    end
    on_intel do
      url "https://github.com/CybeDefend/cybedefend-cli/releases/download/v2.0.1/cybedefend-linux-amd64"
      sha256 "528ae1506c4f8ed033babd6b97a6916bc5e9d74a0e2922cb8306e76037822cfd"
    end
  end

  def install
    binary_name = stable.url.split("/").last
    bin.install binary_name => "cybedefend"
  end

  test do
    output = shell_output("#{bin}/cybedefend version")
    assert_match "2.0.1", output
  end
end

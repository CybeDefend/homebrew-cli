class Cybedefend < Formula
  desc "CybeDefend CLI — scan your code, fetch results, and enforce security policies"
  homepage "https://cybedefend.com"
  version "2.0.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CybeDefend/cybedefend-cli/releases/download/v2.0.2/cybedefend-darwin-arm64"
      sha256 "5cd8b79b53e5d8f9747b286c8b7d035a7035a21fad301c685d53a143dfc55009"
    end
    on_intel do
      url "https://github.com/CybeDefend/cybedefend-cli/releases/download/v2.0.2/cybedefend-darwin-amd64"
      sha256 "69be318312c83dc323aea01bc825cbe59b734ce0113fd017c1e87035d56a8df8"
    end
  end

  on_linux do
    on_arm do
      # No ARM64 Linux binary provided — fall back to amd64
      url "https://github.com/CybeDefend/cybedefend-cli/releases/download/v2.0.2/cybedefend-linux-amd64"
      sha256 "a08fed888e4afc2ee2fad1527594ed28f22ff0d513547cfa3dae69c662c94266"
    end
    on_intel do
      url "https://github.com/CybeDefend/cybedefend-cli/releases/download/v2.0.2/cybedefend-linux-amd64"
      sha256 "a08fed888e4afc2ee2fad1527594ed28f22ff0d513547cfa3dae69c662c94266"
    end
  end

  def install
    binary_name = stable.url.split("/").last
    bin.install binary_name => "cybedefend"
  end

  test do
    output = shell_output("#{bin}/cybedefend version")
    assert_match "2.0.2", output
  end
end

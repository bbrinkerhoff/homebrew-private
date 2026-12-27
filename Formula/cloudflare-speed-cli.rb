class CloudflareSpeedCli < Formula
  desc "Terminal UI for internet speed tests via Cloudflare"
  homepage "https://github.com/kavehtehrani/cloudflare-speed-cli"
  version "1.1.0"

  # version and sha256 values are updated by .github/workflows/update-cloudflare-speed-cli.yml
  on_macos do
    on_arm do
      url "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/download/v#{version}/cloudflare-speed-cli-aarch64-apple-darwin.tar.xz"
      sha256 "a99873c0edc0585d6d64c7b0d92b888a4e8c8ca0fe3879ddd7d2832830236418"
    end
    on_intel do
      url "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/download/v#{version}/cloudflare-speed-cli-x86_64-apple-darwin.tar.xz"
      sha256 "732e52be255427962798408e1aaa9d4a73b75a8ad217887a234f3ddd3f6d721e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/download/v#{version}/cloudflare-speed-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "fba3d432e7e380eb6120b29bc0bbc35e9b67bf1a1ea0293409e4e01e2d4a4b3e"
    end
    on_intel do
      url "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/download/v#{version}/cloudflare-speed-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "d7e2fedc0e2a2fa495e07dbf7bc4dbeb10b35e22acc9d0a894a8de756065f59a"
    end
  end

  def install
    bin.install "cloudflare-speed-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cloudflare-speed-cli --version")
  end
end

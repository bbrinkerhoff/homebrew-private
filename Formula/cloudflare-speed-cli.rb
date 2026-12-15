class CloudflareSpeedCli < Formula
  desc "Terminal UI for internet speed tests via Cloudflare"
  homepage "https://github.com/kavehtehrani/cloudflare-speed-cli"
  version "1.0.12"

  # version and sha256 values are updated by .github/workflows/update-cloudflare-speed-cli.yml
  on_macos do
    on_arm do
      url "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/download/v#{version}/cloudflare-speed-cli-aarch64-apple-darwin.tar.xz"
      sha256 "aba8ac09cd6bee9c1720134e5f997b6344b2b39834310a86f6d4c8d4a6e5fb17"
    end
    on_intel do
      url "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/download/v#{version}/cloudflare-speed-cli-x86_64-apple-darwin.tar.xz"
      sha256 "644d6a7b79de60ba0170783190bfcfabf6f2e868d05720b4bdbbf82a5d1d2bcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/download/v#{version}/cloudflare-speed-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "6d16f018b83c83d236211c4ca5508c5acb4f7216f1a80ba9849a4a14bd068696"
    end
    on_intel do
      url "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/download/v#{version}/cloudflare-speed-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "53d6886b6f70e0de2741b2e0c01c8a5a65d7c7dceacf08cf4a234317a8894764"
    end
  end

  def install
    bin.install "cloudflare-speed-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cloudflare-speed-cli --version")
  end
end

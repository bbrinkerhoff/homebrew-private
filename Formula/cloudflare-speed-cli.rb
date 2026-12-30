class CloudflareSpeedCli < Formula
  desc "Terminal UI for internet speed tests via Cloudflare"
  homepage "https://github.com/kavehtehrani/cloudflare-speed-cli"
  version "1.1.1"

  # version and sha256 values are updated by .github/workflows/update-cloudflare-speed-cli.yml
  on_macos do
    on_arm do
      url "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/download/v#{version}/cloudflare-speed-cli-aarch64-apple-darwin.tar.xz"
      sha256 "a25acff65dcfaec22c26b8536070b7c1dcb91a0bccb8c05fd2f6438e2c4a3b76"
    end
    on_intel do
      url "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/download/v#{version}/cloudflare-speed-cli-x86_64-apple-darwin.tar.xz"
      sha256 "5f78029f4286152ac5a060b07270d8573dcaa51ac3b96be372362724332f4e70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/download/v#{version}/cloudflare-speed-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "561076c626092f5e6de8890ce05796c8d3ff712a6aeafe0e3debacb459f4be91"
    end
    on_intel do
      url "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/download/v#{version}/cloudflare-speed-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "892bd11363a6a0908a10b874976632d5af096b01e1e75d462726fbd7a8ade994"
    end
  end

  def install
    bin.install "cloudflare-speed-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cloudflare-speed-cli --version")
  end
end

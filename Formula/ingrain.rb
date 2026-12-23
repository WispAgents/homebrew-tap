class Ingrain < Formula
  desc "Keep coding agents in line with your team's decisions and learned lint rules"
  homepage "https://github.com/WispAgents/ingrain"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WispAgents/ingrain/releases/download/v0.5.0/ingrain-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "5f870a41ee0993fa64028a5425839489d736e6395675b5c465f0b42c28ae7cf1"
    end
    on_intel do
      url "https://github.com/WispAgents/ingrain/releases/download/v0.5.0/ingrain-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "b40596446fbc1070dd61586957e5fd5ae6073f14ad21ad2051a6fea06de05c80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WispAgents/ingrain/releases/download/v0.5.0/ingrain-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1679d213efb1e5b39ecc8a96572f722084bc3fad8b741d3aad9f56e5df154798"
    end
    on_intel do
      url "https://github.com/WispAgents/ingrain/releases/download/v0.5.0/ingrain-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ec8abc85a196e233d5ac871bbd22249eca92d9c62e294b30d082a395d5569c1"
    end
  end

  def install
    bin.install "ingrain"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ingrain --version")
  end
end

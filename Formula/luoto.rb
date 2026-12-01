class Luoto < Formula
  desc "Create and manage supply-chain-safe dev sandboxes"
  homepage "https://github.com/eetu/luoto"
  version "0.8.2"
  license "MIT"

  on_macos do
    # Desktop notifications under luoto's own name; osascript's come from Script Editor.
    depends_on "terminal-notifier"
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.2/luoto-0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "627e98645dc36987f3d593c44b2e5af1a75f69af1a37d90ad051fd78beeeb5c7"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.2/luoto-0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "1c65c16694c4d20e72e988d13061a2329cf68f2a1a2d1226e03b088c30593d24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.2/luoto-0.8.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f626a28e362c6ca1b531a22f52a8f0a3003d5420a6c8bc53d8a0e3ef54f42654"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.2/luoto-0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d14c7466233f10d0c955ac9d43ee785b3b2c1bfcb1841c14d8c4f4f69ec23c99"
    end
  end

  def install
    bin.install "luoto"
    generate_completions_from_executable(bin/"luoto", shell_parameter_format: :clap)
  end

  def caveats
    if OS.mac? && Hardware::CPU.arm? && MacOS.version >= :tahoe
      <<~EOS
        luoto needs a container runtime: Apple's container (recommended: every env its
        own VM), podman or Docker. For Apple's container:
          brew install container
        Then run:
          luoto setup
      EOS
    else
      <<~EOS
        luoto needs a container runtime: podman or Docker. For podman:
          brew install podman
        Then run:
          luoto setup
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/luoto --version")
  end
end

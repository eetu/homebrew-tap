class Luoto < Formula
  desc "Create and manage supply-chain-safe dev sandboxes"
  homepage "https://github.com/eetu/luoto"
  version "0.8.4"
  license "MIT"

  on_macos do
    # Desktop notifications under luoto's own name; osascript's come from Script Editor.
    depends_on "terminal-notifier"
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.4/luoto-0.8.4-aarch64-apple-darwin.tar.gz"
      sha256 "7cb338a356f093e4c70feb011f8c0a5a4faa2f9f0c307fbf8ba83cbb99d35cf8"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.4/luoto-0.8.4-x86_64-apple-darwin.tar.gz"
      sha256 "5fa0a4e3ccc3a3f4f9e4f35cf000149be254b13024029c7398a757daf21a6613"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.4/luoto-0.8.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81f17bc98ed7732b75935ebeec500d1dbda31233923818894c66e57120cbf2dd"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.4/luoto-0.8.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "30a29deb15cc364399b9f7892867e2a84d70ad4e390fa14583462952fae7d783"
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

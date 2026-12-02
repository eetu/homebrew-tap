class Luoto < Formula
  desc "Create and manage supply-chain-safe dev sandboxes"
  homepage "https://github.com/eetu/luoto"
  version "0.8.3"
  license "MIT"

  on_macos do
    # Desktop notifications under luoto's own name; osascript's come from Script Editor.
    depends_on "terminal-notifier"
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.3/luoto-0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "3490add6fdd96afc38226829415691c880610f501cf7a1b0fe8c2aad2ee68aef"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.3/luoto-0.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "91202ce2299972d78f7269110bc17b7fe024a17ff6f1f5f4f6f00ef49e1ea65c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.3/luoto-0.8.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8990ad759ace304a2e4de5b1c6d903e0fe325ab9f7b52d1bb90f5627584a72fe"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.3/luoto-0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c9434c4e0d51111d4d4521acc75340cae37418cbd31c168b850d9bfc1b40a07a"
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

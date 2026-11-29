class Luoto < Formula
  desc "Create and manage supply-chain-safe dev sandboxes"
  homepage "https://github.com/eetu/luoto"
  version "0.8.0"
  license "MIT"

  on_macos do
    # Desktop notifications under luoto's own name; osascript's come from Script Editor.
    depends_on "terminal-notifier"
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.0/luoto-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "e24addd0b86957237f156e4b754e2270a6d3c1bf0d23264c8c6512cab3440df7"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.0/luoto-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "ce6c1c158e07c0a49d55715db6a731d0eae86066a58200bd5629ac79b4d592cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.0/luoto-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "486a068dc2860d99b81d9d3018d9e45cd2b49ed575e64042a46d220157d1fd50"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.0/luoto-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf7dafff4cb9e83e95d8427cd51647f2ed607f3bb8e8a71b065a8897ef2c8169"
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

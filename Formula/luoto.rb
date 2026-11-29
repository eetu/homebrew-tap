class Luoto < Formula
  desc "Create and manage supply-chain-safe dev sandboxes"
  homepage "https://github.com/eetu/luoto"
  version "0.8.1"
  license "MIT"

  on_macos do
    # Desktop notifications under luoto's own name; osascript's come from Script Editor.
    depends_on "terminal-notifier"
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.1/luoto-0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "7a1756383e2d24a401f711e0219fd39d5157d8d7a3fe1e6c808a2f9ba157df02"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.1/luoto-0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "4b58ca566bd674aee13c84b5e23e11b291ff930fdb5fc451e981d7e97f24f5bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.1/luoto-0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e3a3982ff0978b7befe8a0de5169a2943b8c7a31f44e0ab2407a192390a5db3c"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.1/luoto-0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3a90c6c43af0541bd035b03aec0b24ce4fdfe0ab9854d3dd7b3654295fb9ff7"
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

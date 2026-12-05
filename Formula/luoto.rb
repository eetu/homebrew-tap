class Luoto < Formula
  desc "Create and manage supply-chain-safe dev sandboxes"
  homepage "https://github.com/eetu/luoto"
  version "0.8.5"
  license "MIT"

  on_macos do
    # Desktop notifications under luoto's own name; osascript's come from Script Editor.
    depends_on "terminal-notifier"
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.5/luoto-0.8.5-aarch64-apple-darwin.tar.gz"
      sha256 "36d2dd99a72500483f85236789f035405afdbab6540af8fc69f05b18f6c310c0"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.5/luoto-0.8.5-x86_64-apple-darwin.tar.gz"
      sha256 "b2daa98f562325908719e4edc60d45eccbefac4c6c251a737f2c2e7fa03a3445"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.5/luoto-0.8.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88d727fd9434bc2919f4c7a5c9d82ad962c56685fca6cf46ace5fe8171886ea9"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.5/luoto-0.8.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39a4caee06a51ec181d16cbba3770a5e78c21177b5b04f37b532d6d118449d67"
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

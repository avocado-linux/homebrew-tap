class AvocadoCli < Formula
  desc "Command-line interface for Avocado Linux"
  homepage "https://github.com/avocado-linux/avocado-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/avocado-linux/avocado-cli/releases/download/1.3.0-rc.1/avocado-1.3.0-rc.1_aarch64-apple-darwin.tar.gz"
      sha256 "9825f30ca07dd8f18a0f0e83f7cf2101637a4618edaf2024bb58aa4c23a6d171"
    end
    on_intel do
      url "https://github.com/avocado-linux/avocado-cli/releases/download/1.3.0-rc.1/avocado-1.3.0-rc.1_x86_64-apple-darwin.tar.gz"
      sha256 "559d99af90fd15a0e96b5f442b5ff3e7552705c6c14d42d57478a4ccd80f4395"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avocado-linux/avocado-cli/releases/download/1.3.0-rc.1/avocado-1.3.0-rc.1_aarch64-unknown-linux-musl.tar.gz"
      sha256 "5d9053c64fa43e00aa039b1c4c64615404908be3f0532db099f0b8593cbdc463"
    end
    on_intel do
      url "https://github.com/avocado-linux/avocado-cli/releases/download/1.3.0-rc.1/avocado-1.3.0-rc.1_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "53eec7c5a542c3999d1432a32a21207663511d2314510d9d24d8ce74c2a337d1"
    end
  end

  def install
    bin.install "avocado"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/avocado --version")
  end
end

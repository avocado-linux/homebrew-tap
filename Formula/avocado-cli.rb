class AvocadoCli < Formula
  desc "Command-line interface for Avocado Linux"
  homepage "https://github.com/avocado-linux/avocado-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/avocado-linux/avocado-cli/releases/download/1.3.0/avocado-1.3.0_aarch64-apple-darwin.tar.gz"
      sha256 "44198241e56299853e9c343f04e38ac263881ddd85efac16a909f9ef8931eed2"
    end
    on_intel do
      url "https://github.com/avocado-linux/avocado-cli/releases/download/1.3.0/avocado-1.3.0_x86_64-apple-darwin.tar.gz"
      sha256 "df8257030eb9e9540287c326eee27dfd8c8505aaca3fad9fd8b6b30b4e31684d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avocado-linux/avocado-cli/releases/download/1.3.0/avocado-1.3.0_aarch64-unknown-linux-musl.tar.gz"
      sha256 "acc103de2a343d9c2670feaf91e8f2047040f12921e772c576866df446d39023"
    end
    on_intel do
      url "https://github.com/avocado-linux/avocado-cli/releases/download/1.3.0/avocado-1.3.0_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06fe44aa64c54603762560998901c726e076d60674a4acb97b5b43f6ce88c212"
    end
  end

  def install
    bin.install "avocado"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/avocado --version")
  end
end

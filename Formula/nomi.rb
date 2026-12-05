# Rendered by scripts/homebrew-formula.sh in github.com/nomi-language/nomi
# from packaging/homebrew/nomi.rb and the checksums of release v0.0.6.
# Do not edit: render it again for the next release.
class Nomi < Formula
  desc "Statically typed, immutable, functional-first programming language"
  homepage "https://nomi-lang.org"
  version "0.0.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_darwin_arm64.tar.gz"
      sha256 "5e6618bcd93a61573dc6a047e97b33d29e063926c7674528cc9e035987df11a8"
    end
    on_intel do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_darwin_amd64.tar.gz"
      sha256 "ef3ee80878e3d444c97c1bb320b032a4ac1b0a626f111d88ce31f1b755256df9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_linux_arm64.tar.gz"
      sha256 "a39cb1463f2d9c2bd17ac9374a1a1ba5c541db447c9ffdabfa7e58b72b18c75b"
    end
    on_intel do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_linux_amd64.tar.gz"
      sha256 "43e881b8556337494b03d8cb2a8e69e5523bf56fa5fe0dd62a65cab7b90b29a4"
    end
  end

  def install
    bin.install "nomi"
  end

  test do
    assert_match "nomi v#{version} ", shell_output("#{bin}/nomi --version")
    (testpath/"hello.nomi").write <<~NOMI
      import std::io

      fn main()
          io.print("Hello, Nomi!")
      end
    NOMI
    assert_equal "Hello, Nomi!\n", shell_output("#{bin}/nomi run #{testpath}/hello.nomi")
  end
end

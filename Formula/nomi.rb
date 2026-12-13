# Rendered by scripts/homebrew-formula.sh in github.com/nomi-language/nomi
# from packaging/homebrew/nomi.rb and the checksums of release v0.0.11.
# Do not edit: render it again for the next release.
class Nomi < Formula
  desc "Statically typed, immutable, functional-first programming language"
  homepage "https://nomi-lang.org"
  version "0.0.11"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_darwin_arm64.tar.gz"
      sha256 "5918e41473e3921cc35d5d797b0cbd7ec04bc44465e4f777615b4986f9f3ff76"
    end
    on_intel do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_darwin_amd64.tar.gz"
      sha256 "bb6f9c29050029b4e84d6f030a8d9b815e7ede3fba9f5e11cb2440826a6df0d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_linux_arm64.tar.gz"
      sha256 "a833e9e79d7c6607e9f534fab4cd13598947ea3c310ddf5091898c62c784fbd2"
    end
    on_intel do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_linux_amd64.tar.gz"
      sha256 "045d88754024bac4f26b29ea49e2aa4e6ca9be4e5e1812b415b0c4859bc4cbe8"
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

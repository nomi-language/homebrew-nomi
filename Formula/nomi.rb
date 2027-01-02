# Rendered by scripts/homebrew-formula.sh in github.com/nomi-language/nomi
# from packaging/homebrew/nomi.rb and the checksums of release v0.0.18.
# Do not edit: render it again for the next release.
class Nomi < Formula
  desc "Statically typed, immutable, functional-first programming language"
  homepage "https://nomi-lang.org"
  version "0.0.18"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_darwin_arm64.tar.gz"
      sha256 "1af8e63542be6d5bb772f8d25799f03b63f915ed9a45d77a471a6d217040e63b"
    end
    on_intel do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_darwin_amd64.tar.gz"
      sha256 "810a752fadb261f68f134dbc1af56262800d8f8d938bc7af98d497bb0466082e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_linux_arm64.tar.gz"
      sha256 "42e8a11ddc652ab7dd751a1c8cb732a92021fa121797ca369188ab4a0fc8c47a"
    end
    on_intel do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_linux_amd64.tar.gz"
      sha256 "52431d94da65dab918a45239145c0af5bfe1d5947a81ca844ca459d75e28400d"
    end
  end

  # The archive holds nomi and the engines that nomi looks for beside itself.
  # Only nomi is linked to where PATH finds it.
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"nomi"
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
    system bin/"nomi", "build", testpath/"hello.nomi", "-o", testpath/"hello"
    assert_equal "Hello, Nomi!\n", shell_output(testpath/"hello")
  end
end

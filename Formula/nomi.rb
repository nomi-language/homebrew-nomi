# Rendered by scripts/homebrew-formula.sh in github.com/nomi-language/nomi
# from packaging/homebrew/nomi.rb and the checksums of release v0.0.19.
# Do not edit: render it again for the next release.
class Nomi < Formula
  desc "Statically typed, immutable, functional-first programming language"
  homepage "https://nomi-lang.org"
  version "0.0.19"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_darwin_arm64.tar.gz"
      sha256 "c59a8c09da002fc285ddc257f166d0cb1483d6b91ba306c21734a601a1b22b90"
    end
    on_intel do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_darwin_amd64.tar.gz"
      sha256 "17e404a697e9e96e72a17c51e673aaee8fb942a0d53eb6559c7fcd430dfbb323"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_linux_arm64.tar.gz"
      sha256 "8bf6d7240ba9f07902669432061677cb352cefb07f73709bb5346f241a7f6319"
    end
    on_intel do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_linux_amd64.tar.gz"
      sha256 "9576e781c5a2b0dc3b5d21f55a6a0cfbf66d902ca3bd5f5bc7ffbc36e86362e0"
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

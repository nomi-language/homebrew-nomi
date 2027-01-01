# Rendered by scripts/homebrew-formula.sh in github.com/nomi-language/nomi
# from packaging/homebrew/nomi.rb and the checksums of release v0.0.15.
# Do not edit: render it again for the next release.
class Nomi < Formula
  desc "Statically typed, immutable, functional-first programming language"
  homepage "https://nomi-lang.org"
  version "0.0.15"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_darwin_arm64.tar.gz"
      sha256 "fe3883491d7bc6b7f7ade78cdc2fea88ce6c620772ab1f84022036e661c5411b"
    end
    on_intel do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_darwin_amd64.tar.gz"
      sha256 "839e59bf8df8f9254ef6cc367939d8a82b00a27928f57b316a0beee2151040fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_linux_arm64.tar.gz"
      sha256 "fa36cb2200e25c9fb65e86edb27e4fc8b8cc198feb2f2c98232ef318dbf598aa"
    end
    on_intel do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_linux_amd64.tar.gz"
      sha256 "b9dfd9139b79775bf5315a235f3e44ca6396991a1f699c086b8d793f71041af1"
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

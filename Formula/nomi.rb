# Rendered by scripts/homebrew-formula.sh in github.com/nomi-language/nomi
# from packaging/homebrew/nomi.rb and the checksums of release v0.0.16.
# Do not edit: render it again for the next release.
class Nomi < Formula
  desc "Statically typed, immutable, functional-first programming language"
  homepage "https://nomi-lang.org"
  version "0.0.16"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_darwin_arm64.tar.gz"
      sha256 "38c532c463bcbac92e55c83bf59ebc420afdc2987608edabd52027eb2f13b093"
    end
    on_intel do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_darwin_amd64.tar.gz"
      sha256 "d92d9396f1be152d9960d4598a5330d054b492a24967a1435e1746be2656780d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_linux_arm64.tar.gz"
      sha256 "38069e281752e1bf8cd981a8c9d863a7eb53850ad55f2e62b9b2c70f461915a0"
    end
    on_intel do
      url "https://github.com/nomi-language/nomi/releases/download/v#{version}/nomi_v#{version}_linux_amd64.tar.gz"
      sha256 "cc0ff82fa47b0848af129fcaba8a9f35185736dee6fcc047d380c28d55f7f2dc"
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

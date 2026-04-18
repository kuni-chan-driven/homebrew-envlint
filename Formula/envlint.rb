class Envlint < Formula
  desc "Linter for .env files — detect duplicate keys, missing values, and whitespace issues"
  homepage "https://github.com/kuni-chan-driven/envlint"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kuni-chan-driven/envlint/releases/download/v0.1.0/envlint_Darwin_arm64.tar.gz"
      sha256 "0a7965b8aa0f4f90231a1a841ec0afc96da251ea598db6b2b554fbba705946e1"
    end
    on_intel do
      url "https://github.com/kuni-chan-driven/envlint/releases/download/v0.1.0/envlint_Darwin_x86_64.tar.gz"
      sha256 "c61ba797b1cd905c9cf0bc5ca770a3a2a1eadc48355e893aa7415c38785edc37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kuni-chan-driven/envlint/releases/download/v0.1.0/envlint_Linux_arm64.tar.gz"
      sha256 "c68bca010577fcb907d2fb93194e858014c831e7bb1af4d82c89a0017f525fe4"
    end
    on_intel do
      url "https://github.com/kuni-chan-driven/envlint/releases/download/v0.1.0/envlint_Linux_x86_64.tar.gz"
      sha256 "647d7d6f6d3952ccc86cb30782a8d6e856f4e8c92869de4a1ddd556441aad025"
    end
  end

  def install
    bin.install Dir["envlint_*"].first => "envlint"
  end

  test do
    system "#{bin}/envlint", "--version"
  end
end

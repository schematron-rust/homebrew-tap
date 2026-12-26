class Schematron < Formula
  desc "Validate XML against Schematron schemas and generate fake documents"
  homepage "https://schematron-rust.github.io"
  version "0.26.1"
  license any_of: [
    "MIT",
    "Apache-2.0",
    "BSD-3-Clause",
    "GPL-2.0-only",
    "GPL-3.0-only",
    "OGL-UK-3.0",
    "CC-BY-SA-4.0",
  ]

  bottle do
    root_url "https://github.com/schematron-rust/homebrew-tap/releases/download/schematron-0.26.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b06a87bc717189f52ade3e4bc73b4bdef206d82e2900f6cd417a472dee1e128d"
    sha256 cellar: :any_skip_relocation, big_sur:       "01ced75f110b0efe8f52684744796a86b2a76f397774d443b09f4da5fd5e487b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "9f5bb655f227a672d6d606677590a1454dffa7b5b41b7e1ab711a172192e07db"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c3b18dcb4ad80be509aba4765a74d1234133c751d7c12ba379b7c0e61c3d5865"
  end

  on_macos do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.26.1/schematron-0.26.1-aarch64-apple-darwin.tar.gz"
      sha256 "5563bdfe272e4142d0ecf47e7a52046fba15497c04ae5dc1ea7cc321b1b12663"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.26.1/schematron-0.26.1-x86_64-apple-darwin.tar.gz"
      sha256 "6a6e4d6727e67f846ab36d0ebea7b827f12a5a780891ff0d0ac68ed83f5d9f33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.26.1/schematron-0.26.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "19fbc0e586dc86e605c02897d54ee232f11d03bfe8be633f940250ab7979ecda"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.26.1/schematron-0.26.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8a1ab4d97fe4a3c8947f21a3cf3fa967d0d2fb319c35d39278c6c1908a2c6fb9"
    end
  end

  def install
    bin.install "schematron"
  end

  test do
    (testpath/"rules.sch").write <<~XML
      <schema xmlns="http://purl.oclc.org/dsdl/schematron">
        <pattern>
          <rule context="order">
            <assert test="total &gt; 0">The total must be positive.</assert>
          </rule>
        </pattern>
      </schema>
    XML
    system bin/"schematron", "fake", "-s", "rules.sch", "-o", "order.xml"
    system bin/"schematron", "-s", "rules.sch", "order.xml"
  end
end

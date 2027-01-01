class Schematron < Formula
  desc "Validate XML against Schematron schemas and generate fake documents"
  homepage "https://schematron-rust.github.io"
  version "0.29.0"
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
    root_url "https://github.com/schematron-rust/homebrew-tap/releases/download/schematron-0.29.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "962da0fefefd8f416a19965d4dba51d9435d3578cba0048f83001e005d4af28b"
    sha256 cellar: :any_skip_relocation, big_sur:       "f5a3b99a405a292455d226509b848fc001e7046154d1d531b65819bd78a12e5a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "07800ddb690b7a1d4355f1cab8e9eb6feb7c6f184e4b098ddf9b0e94c6c24eb5"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "74e1a499addd14938e2c91172965dfba6f920165e3ea0c9f5ce93b2e58bf5bf5"
  end

  on_macos do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.29.0/schematron-0.29.0-aarch64-apple-darwin.tar.gz"
      sha256 "76318b883b534028363da3d381071938c2cba3c4265b16ba7458fe12023bcdbc"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.29.0/schematron-0.29.0-x86_64-apple-darwin.tar.gz"
      sha256 "d23f8aeaee06ed5197eb4d3ff0aa6e5968c1d36bc5bde3f26809168bd4cff2c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.29.0/schematron-0.29.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a66dd4b965b55646a0a055752c9f58ce3064c34abd9427df125804cd7433a59a"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.29.0/schematron-0.29.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "69ab8a254adef442cd3327e27ccce249f934bbce6b91f9688b2fc0a3d5d5afd0"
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

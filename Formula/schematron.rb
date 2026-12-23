class Schematron < Formula
  desc "Validate XML against Schematron schemas and generate fake documents"
  homepage "https://schematron-rust.github.io"
  version "0.23.0"
  license any_of: [
    "MIT",
    "Apache-2.0",
    "BSD-3-Clause",
    "GPL-2.0-only",
    "GPL-3.0-only",
    "OGL-UK-3.0",
    "CC-BY-SA-4.0",
  ]

  on_macos do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.23.0/schematron-0.23.0-aarch64-apple-darwin.tar.gz"
      sha256 "1c0b2c589d9d46383905173c51c634b29c76da156e262f849fb1c3a6c1d57155"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.23.0/schematron-0.23.0-x86_64-apple-darwin.tar.gz"
      sha256 "7626f2020a1c8bf0f3a729d86ee7b0dcf128bcb40cf2183691a6942b11c1ebd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.23.0/schematron-0.23.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "30d2528e388408682b73d2f623ad119bc1c450bd438c7a0735cd6253c57ca82c"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.23.0/schematron-0.23.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e21c3151927ea0fc3f1ee10379be0e03e5bcd902faa983559505d56540bf729b"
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

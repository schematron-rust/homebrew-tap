class Schematron < Formula
  desc "Validate XML against Schematron schemas and generate fake documents"
  homepage "https://schematron-rust.github.io"
  version "0.22.0"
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
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.22.0/schematron-0.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "a079d0dd9863064b9bf7298da2e6b4e3bbc1678188d482ef73b679bd51daeb84"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.22.0/schematron-0.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "4e90b6a606d268f064794d741104f7a9cf49ada5aefc345a4e98040606158cdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.22.0/schematron-0.22.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dbb07840268f3930d6539996b7fa766e3b0ab844f26ca369afe366f8aed5e092"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.22.0/schematron-0.22.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "90674e3968205af6a622ebd8be9faa74d00b1a22bb551054cd6a23a7a2fb35f1"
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

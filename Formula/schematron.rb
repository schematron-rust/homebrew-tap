class Schematron < Formula
  desc "Validate XML against Schematron schemas and generate fake documents"
  homepage "https://schematron-rust.github.io"
  version "0.28.0"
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
    root_url "https://github.com/schematron-rust/homebrew-tap/releases/download/schematron-0.28.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8510cbe6a5c4fc681b1b66803f69466a351468674ef50558aa213e2cf76e5fb1"
    sha256 cellar: :any_skip_relocation, big_sur:       "7810ef6587adb053969b0a67760804970562957e5f70b65105a2bbd845d59c91"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "17b4be80abe718442d632a20cee5621e4866a6d4586d6a59be8ddd3b556a3016"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "501d011d4799fe3bb4c84431675ed723fa9587cec0f95b092ed3be42d93dde83"
  end

  on_macos do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.28.0/schematron-0.28.0-aarch64-apple-darwin.tar.gz"
      sha256 "df51372e239302b94fefaae893477f9f603ca400f17ce0e72db972b2ad504cfb"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.28.0/schematron-0.28.0-x86_64-apple-darwin.tar.gz"
      sha256 "a9601f7fcb4c4fe43aca4248265e6f32581ed053f306658dba82756e9fbba34a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.28.0/schematron-0.28.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d78e7bf244d6e8d6760743b8ff2f28e6520d120c77126c5261873faffa5dc88f"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.28.0/schematron-0.28.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d887e3461f45b8957b00183f04483619e390333a243c1f812db7ff1af136b0b4"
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

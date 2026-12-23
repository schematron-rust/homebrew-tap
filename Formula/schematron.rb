class Schematron < Formula
  desc "Validate XML against Schematron schemas and generate fake documents"
  homepage "https://schematron-rust.github.io"
  version "0.24.1"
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
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.24.1/schematron-0.24.1-aarch64-apple-darwin.tar.gz"
      sha256 "8d638a3c8946a78b5920402de53935dc4a8977c074841c9bcf11fddd38e0252e"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.24.1/schematron-0.24.1-x86_64-apple-darwin.tar.gz"
      sha256 "04f841b572945f45442aaf98db57fbe79ebfeec4cfbdbdfde09d12a7c747783d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.24.1/schematron-0.24.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ddf7d1dea31ac450f62fd4035814a0786685628013f620959950b24de5b44882"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.24.1/schematron-0.24.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "33467e1e1718fbed5cf6666131b695ca57bc90410d6e5646ed84a019a8a984e2"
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

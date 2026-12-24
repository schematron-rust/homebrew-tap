class Schematron < Formula
  desc "Validate XML against Schematron schemas and generate fake documents"
  homepage "https://schematron-rust.github.io"
  version "0.25.0"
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
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.25.0/schematron-0.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "e6ec887bab4006fb651a8aa1e2409a4a1ac4c797d05ac023858e57133ae4dad0"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.25.0/schematron-0.25.0-x86_64-apple-darwin.tar.gz"
      sha256 "b3497c792fda980fed653faffaf3bef79d09a4b0197ea400d2f9d3ba6c95ccaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.25.0/schematron-0.25.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b2e13efc46d355809f72586205859db79162b402fd533684121eee46271e77cb"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.25.0/schematron-0.25.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "70648bd4d291c330d103ae9d7e81abd8f4ea400bcb2b3a28de67d6864f89eec4"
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

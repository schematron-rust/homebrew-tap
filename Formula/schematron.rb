class Schematron < Formula
  desc "Validate XML against Schematron schemas and generate fake documents"
  homepage "https://schematron-rust.github.io"
  version "0.24.0"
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
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.24.0/schematron-0.24.0-aarch64-apple-darwin.tar.gz"
      sha256 "95d177ef442d192da1ba17426cd8917f34663522027f624725d01999c45e0531"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.24.0/schematron-0.24.0-x86_64-apple-darwin.tar.gz"
      sha256 "ca2bda3457c13a6e7466bd49e1e7d0817ab21372045d9801b0768f0700e5a57a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.24.0/schematron-0.24.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "42604984d5dda6f46c8d958c015bc4d0f8c3d3d786280cba0b4309bc925364e6"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.24.0/schematron-0.24.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b5598936e0b4b6737af3887ced31016dc184ab5ed7cd3dac543b65dbed4e6185"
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

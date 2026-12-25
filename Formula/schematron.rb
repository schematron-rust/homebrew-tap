class Schematron < Formula
  desc "Validate XML against Schematron schemas and generate fake documents"
  homepage "https://schematron-rust.github.io"
  version "0.26.0"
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
    root_url "https://github.com/schematron-rust/homebrew-tap/releases/download/schematron-0.26.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "bf24d0c921c235c506527c20723ef4bf53dfd95b56b6b19c34d7664b905be895"
    sha256 cellar: :any_skip_relocation, big_sur:       "d49bf74c07bc96b058a2c569e93a723f9c98fc832139dbb434484ac954c05720"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "563a6bf05647db75d7e6774ca02176d3036a643b5682e78b6e4d02b42183f89c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e2b4b4422616013399a5e36cf8f49bb753202f62ce07f98926afa5408a751a15"
  end

  on_macos do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.26.0/schematron-0.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "b05a6ce8f83548ab7dcd10384ad8ef0cbf78bb7d958d666da4b27e1442eaa50f"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.26.0/schematron-0.26.0-x86_64-apple-darwin.tar.gz"
      sha256 "b69d92af43185bd99038049d07111c6f9f01efcda6d7c867780ccca08053d46b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.26.0/schematron-0.26.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "abf54938e480e291d8b5a0f74d06197c3683a389f26a07acfbdfcb944a741b26"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.26.0/schematron-0.26.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "00ea67fb25fcefffd58b60b3170ae28e969417c9043d1b3775262fbd06367eaf"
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

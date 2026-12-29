class Pyscriptc < Formula
  desc "Compile Python programs into single-file executables with an embedded CPython"
  homepage "https://github.com/sigilco/pyscriptc"
  version "0.13.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sigilco/pyscriptc/releases/download/v0.13.1/pyscriptc-macos-arm64"
      sha256 "fa8e9c34fe682b73f97cd8d0abf1556762f3c38c1591c75276bd73405b28b05a"
    end
    on_intel do
      url "https://github.com/sigilco/pyscriptc/releases/download/v0.13.1/pyscriptc-macos-x86_64"
      sha256 "a8e2138417877452490a258e3a724b87be62d43160f770224e50057f5108a5b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sigilco/pyscriptc/releases/download/v0.13.1/pyscriptc-linux-aarch64"
      sha256 "83a2473a7619ae365f20ba783e3090fcae924b861bde93cff90d128750af5913"
    end
    on_intel do
      url "https://github.com/sigilco/pyscriptc/releases/download/v0.13.1/pyscriptc-linux-x86_64"
      sha256 "f0d50662ba9e6a9fc9fe0ecc873b5f3a54d0229f0800272ea1a98d65aa9aad56"
    end
  end

  def install
    if OS.linux? && OS::Linux::Glibc.system_version < Version.new("2.38")
      odie "pyscriptc Linux binaries require glibc 2.38 or newer; install the PyPI wheel instead"
    end

    bin.install Dir["pyscriptc-*"].first => "pyscriptc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pyscriptc --version")
  end
end

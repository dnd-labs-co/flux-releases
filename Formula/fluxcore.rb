class Fluxcore < Formula
  desc "C++ compiler and simulator for FPGA hardware"
  homepage "https://github.com/dnd-labs-co/flux-releases"
  version "0.2.0"

  on_arm do
    url "https://github.com/dnd-labs-co/flux-releases/releases/download/v0.2.0/flux-0.2.0-macos-arm64.tar.gz"
    sha256 "4f72330111a3adf83a1eb9cdca086f9af42f1464548465f178f9654a95314e73"
  end

  on_intel do
    url "https://github.com/dnd-labs-co/flux-releases/releases/download/v0.2.0/flux-0.2.0-macos-x86_64.tar.gz"
    sha256 "4c52df84393059a28b5fb3c3519c00a294b2b72682f2cc6ce96078d7134d0531"
  end

  depends_on macos: :sequoia

  conflicts_with "homebrew/core/flux", "fluxcd", "fantom", because: "all install a flux executable"

  def install
    prefix.install "bin", "lib", "share"
  end

  test do
    (testpath/"gate.flux").write <<~SOURCE
      __fpga void gate(bits<1> input, bits<1>& output) {
        output = input;
      }
    SOURCE
    assert_match "circuit @gate",
                 shell_output("#{bin}/flux --emit=flat-circuit --top=gate gate.flux")
  end
end

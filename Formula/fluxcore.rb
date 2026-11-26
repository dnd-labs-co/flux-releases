class Fluxcore < Formula
  desc "C++ compiler and simulator for FPGA hardware"
  homepage "https://github.com/dnd-labs-co/flux-releases"
  version "0.1.0"

  on_arm do
    url "https://github.com/dnd-labs-co/flux-releases/releases/download/v0.1.0/flux-0.1.0-macos-arm64.tar.gz"
    sha256 "014e3555b090effa6e24d1ffe35409284de9c4c3353d94ce1da45a311a7f024b"
  end

  on_intel do
    url "https://github.com/dnd-labs-co/flux-releases/releases/download/v0.1.0/flux-0.1.0-macos-x86_64.tar.gz"
    sha256 "6ac4f8b19db64adfbe5fbc694a4951a258232d35ba13728fa5ac821d97f73b16"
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

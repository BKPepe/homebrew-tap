class Bouwer < Formula
  desc "OpenWrt firmware builder GUI"
  homepage "https://github.com/GeorgeSapkin/bouwer"
  version "0.3.0-rc.1"
  license "GPL-3.0-only"

  url "https://github.com/BKPepe/bouwer/releases/download/v0.3.0-rc.1/bouwer-v0.3.0-rc.1-macos-aarch64.tar.gz"
  sha256 "691d58d0961c874a4bf250c727bce05e25622621fb5881522c2bc7c298cee095"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "bouwer"
  end

  def caveats
    <<~EOS
      Bouwer needs a running Podman machine (or Docker) to build firmware:
        brew install podman
        podman machine init
        podman machine start
    EOS
  end

  test do
    assert_predicate bin/"bouwer", :executable?
  end
end

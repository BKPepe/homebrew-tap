cask "bouwer" do
  version "0.3.0-rc.1"
  sha256 "691d58d0961c874a4bf250c727bce05e25622621fb5881522c2bc7c298cee095"

  url "https://github.com/BKPepe/bouwer/releases/download/v#{version}/bouwer-v#{version}-macos-aarch64.tar.gz"
  name "Bouwer"
  desc "OpenWrt firmware builder GUI"
  homepage "https://github.com/GeorgeSapkin/bouwer"

  binary "bouwer"

  caveats <<~EOS
    Bouwer needs a running Podman machine (or Docker) to build firmware:
      brew install podman
      podman machine init
      podman machine start
  EOS
end

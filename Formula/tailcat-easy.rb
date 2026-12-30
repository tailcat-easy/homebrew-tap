class TailcatEasy < Formula
  desc "Pair devices and forward local services through encrypted tunnels"
  homepage "https://github.com/tailcat-easy/tailcat-easy"
  version "0.3.1"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/tailcat-easy/tailcat-easy/releases/download/v0.3.1/tailcat-easy-v0.3.1-macos-arm64.tar.gz"
      sha256 "b6407ee5d20db23bc9bb019b95ef7c7dd8aa5c336ab0d204d4ea0ac8e7bf49af"
    end
    on_intel do
      url "https://github.com/tailcat-easy/tailcat-easy/releases/download/v0.3.1/tailcat-easy-v0.3.1-macos-amd64.tar.gz"
      sha256 "30fe9555f56b28672468f64c8cf54b1477f5406b57c4ef39f65cf30d5cc15139"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tailcat-easy/tailcat-easy/releases/download/v0.3.1/tailcat-easy-v0.3.1-linux-arm64.tar.gz"
      sha256 "de8e7a7b4ef14b533c801da9ef0092ce40f45c352abf4676994df244474ab4a0"
    end
    on_intel do
      url "https://github.com/tailcat-easy/tailcat-easy/releases/download/v0.3.1/tailcat-easy-v0.3.1-linux-amd64.tar.gz"
      sha256 "b5355b18dfef227cee4b353a0ab3462694e0605b329e4978683e6a5e331f38c2"
    end
  end

  def install
    bin.install "tailcat-easy", "tailcat-easy-gui"
    doc.install "LICENSE", "THIRD_PARTY_LICENSES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tailcat-easy version")
  end
end

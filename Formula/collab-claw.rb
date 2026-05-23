class CollabClaw < Formula
  desc "Pair-program with one Claude across multiple laptops"
  homepage "https://github.com/sankalpgunturi/collab-claw"
  url "https://github.com/sankalpgunturi/collab-claw/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "c36bd14e9989c3ff28ef0bebbadf5ead3dc7e2f17b2b89686ef81401bce53155"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/collab-claw"
  end

  test do
    assert_match(/collab-claw v/, shell_output("#{bin}/collab-claw version"))
  end
end

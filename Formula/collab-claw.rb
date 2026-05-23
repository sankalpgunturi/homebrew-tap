class CollabClaw < Formula
  desc "Pair-program with one Claude across multiple laptops"
  homepage "https://github.com/sankalpgunturi/collab-claw"
  url "https://github.com/sankalpgunturi/collab-claw/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "71e308058052d8bb516c8a2f14960e662c626f2d3e8044415b55dc88a0183ff5"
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

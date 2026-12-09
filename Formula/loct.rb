class Loct < Formula
  desc "Structural code intelligence for AI agents (loct, loctree, loctree-mcp, loctree-lsp)"
  homepage "https://loct.io"
  version "0.15.3"
  license "BUSL-1.1"

  conflicts_with "loctree", because: "both install loct, loctree, loctree-mcp, and loctree-lsp"

  on_macos do
    on_arm do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.15.3/loctree-0.15.3-aarch64-apple-darwin.tar.gz"
      sha256 "6d9304b3717273c767de2657f208ba40d3cded44d46ad0bcecb04f7a9eefdd8b"
    end

    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.15.3/loctree-0.15.3-x86_64-apple-darwin.tar.gz"
      sha256 "39ce123ffc07e5778a82e0de937903e55025ba5c3df1fd8de09f68a1e96ae877"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.15.3/loctree-0.15.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f16a31268e32f55f85ae5e205963073f92c34f08c74c871b5ae078c858e55f4"
    end
  end

  def install
    root = Dir.exist?("bin") ? Pathname.new("bin") : Pathname.new(".")
    %w[loct loctree loctree-mcp loctree-lsp].each do |exe|
      candidate = root/exe
      bin.install candidate if candidate.exist?
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loct --version")

    (testpath/"test.js").write("export const answer = 42;\n")
    output = shell_output("#{bin}/loct #{testpath}")
    assert_match "test.js", output
  end
end
